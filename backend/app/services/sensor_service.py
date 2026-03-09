import logging
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from sqlalchemy import update
from typing import List, Union
from app.models.sensor import SensorData, SensorStatus, SensorStateStatus, SensorMode
from app.schemas.sensor import SensorDataCreate
from datetime import datetime, timezone

logger = logging.getLogger(__name__)

async def process_sensor_data(db: AsyncSession, payload: Union[SensorDataCreate, List[SensorDataCreate]], received_at: datetime):
    """
    수신된 센서 데이터를 처리합니다.
    배치 삽입을 지원하며 센서 상태의 원자적 업데이트를 보장합니다.
    """
    try:
        # 리스트 형태로 정규화
        if not isinstance(payload, list):
            payload = [payload]

        data_objects = []
        status_updates = {} # serial_number -> {last_received_at, mode}

        for item in payload:
            # SensorData 모델 인스턴스 생성
            new_data = SensorData(
                serial_number=item.serial_number,
                timestamp=item.timestamp, # Pydantic 검증기를 통해 UTC로 정규화됨
                server_received_at=received_at,
                mode=item.mode,
                temperature=item.temperature,
                humidity=item.humidity,
                pressure=item.pressure,
                location=item.location.model_dump() if item.location else {},
                air_quality=item.air_quality
            )
            data_objects.append(new_data)
            
            # 시리얼 번호별로 가장 최신 타임스탬프를 추적하여 상태를 정확하게 업데이트
            if item.serial_number not in status_updates:
                status_updates[item.serial_number] = {"last_received_at": item.timestamp, "mode": item.mode}
            else:
                if item.timestamp > status_updates[item.serial_number]["last_received_at"]:
                    status_updates[item.serial_number] = {"last_received_at": item.timestamp, "mode": item.mode}

        # 1단계: 센서 지표 벌크 삽입
        db.add_all(data_objects)

        # 2단계: 효율적인 상태 업데이트/생성 (UPSERT 로직 시뮬레이션)
        # 참고: 실제 UPSERT는 DB 엔진에 따라 다름 (예: PostgreSQL on_conflict_do_update).
        # 여기서는 안전한 비동기 호환 방식을 사용합니다.
        for serial_number, stat_info in status_updates.items():
            result = await db.execute(select(SensorStatus).filter(SensorStatus.serial_number == serial_number).with_for_update())
            sensor_status = result.scalars().first()

            if sensor_status:
                # 들어오는 데이터가 더 최신인 경우에만 업데이트 (데이터 도착 순서 역전 방지)
                if stat_info["last_received_at"] > sensor_status.last_received_at.replace(tzinfo=timezone.utc):
                    sensor_status.last_received_at = stat_info["last_received_at"]
                    sensor_status.mode = stat_info["mode"]
                    sensor_status.status = SensorStateStatus.HEALTHY
            else:
                # 처음 보는 센서인 경우 상태 레코드 생성
                new_status = SensorStatus(
                    serial_number=serial_number,
                    last_received_at=stat_info["last_received_at"],
                    mode=stat_info["mode"],
                    status=SensorStateStatus.HEALTHY
                )
                db.add(new_status)

        # 모든 작업의 원자성을 보장하기 위해 트랜잭션 커밋 (유실 없는 수집)
        await db.commit()
        logger.info(f"성공적으로 {len(data_objects)}개의 레코드를 처리했습니다. 센서 목록: {list(status_updates.keys())}")
        return {"message": "데이터가 성공적으로 처리되었습니다.", "records_inserted": len(data_objects)}
    except Exception as e:
        await db.rollback()
        logger.error(f"센서 데이터 처리 실패: {str(e)}", exc_info=True)
        raise e
