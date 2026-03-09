import asyncio
import logging
from sqlalchemy.future import select
from sqlalchemy import update
from datetime import datetime, timezone, timedelta
from app.db.database import AsyncSessionLocal
from app.models.sensor import SensorStatus, SensorStateStatus, SensorMode

logger = logging.getLogger(__name__)

async def check_sensor_status():
    """
    주기적으로 모든 센서의 상태를 확인합니다.
    NORMAL 모드: 마지막 수신 후 10분 초과 시 -> FAILURE
    EMERGENCY 모드: 마지막 수신 후 10초 초과 시 -> FAILURE
    """
    now_utc = datetime.now(timezone.utc)
    
    try:
        async with AsyncSessionLocal() as session:
            # 타임아웃 여부를 확인하기 위해 현재 HEALTHY 상태인 센서들을 가져옵니다.
            result = await session.execute(
                select(SensorStatus).filter(SensorStatus.status == SensorStateStatus.HEALTHY)
            )
            sensors = result.scalars().all()
            
            failure_sn_list = []
            for sensor in sensors:
                # last_received_at을 UTC 인식 객체로 취급하도록 보장합니다.
                last_rcv = sensor.last_received_at.replace(tzinfo=timezone.utc)
                delta = now_utc - last_rcv
                
                # 모드별 실패 판별 로직
                if sensor.mode == SensorMode.NORMAL and delta > timedelta(minutes=10):
                    failure_sn_list.append(sensor.serial_number)
                elif sensor.mode == SensorMode.EMERGENCY and delta > timedelta(seconds=10):
                    failure_sn_list.append(sensor.serial_number)
                    
            if failure_sn_list:
                # 센서들을 FAILURE 상태로 배치 업데이트합니다.
                await session.execute(
                    update(SensorStatus)
                    .where(SensorStatus.serial_number.in_(failure_sn_list))
                    .values(status=SensorStateStatus.FAILURE)
                )
                await session.commit()
                logger.warning(f"타임아웃으로 인해 센서가 FAILURE로 표시됨: {failure_sn_list}")
                
    except Exception as e:
        logger.error(f"센서 상태 확인 중 오류 발생: {str(e)}", exc_info=True)
