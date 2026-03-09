from fastapi import APIRouter, Depends, Query, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.future import select
from sqlalchemy import desc, func
from typing import List, Union, Optional
from datetime import datetime, timezone
from app.db.database import get_db
from app.models.sensor import SensorData, SensorStatus, SensorMode, SensorStateStatus
from app.schemas.sensor import SensorDataCreate, SensorDataResponse, SensorStatusResponse
from app.schemas.common import PaginatedResponse, create_pagination
from app.services.sensor_service import process_sensor_data

router = APIRouter()

@router.post("/data", status_code=201)
async def ingest_sensor_data(
    payload: Union[SensorDataCreate, List[SensorDataCreate]], 
    db: AsyncSession = Depends(get_db)):
    """센서 데이터를 수신합니다 (단일 또는 배치). Pydantic 내에서 타임존 변환을 처리합니다."""
    try:
        result = await process_sensor_data(db, payload, datetime.now(timezone.utc))
        return {"success": True, "detail": result}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/data", response_model=PaginatedResponse[SensorDataResponse])
async def get_sensor_data(
    serial_number: Optional[str] = None,
    mode: Optional[SensorMode] = None,
    start_time: Optional[datetime] = None,
    end_time: Optional[datetime] = None,
    skip: int = Query(0, ge=0),
    limit: int = Query(10, ge=1, le=100),
    db: AsyncSession = Depends(get_db)
):
    """필터링 및 페이지네이션을 포함하여 센서 데이터를 조회합니다."""
    query = select(SensorData)
    if serial_number: query = query.filter(SensorData.serial_number == serial_number)
    if mode: query = query.filter(SensorData.mode == mode)
    if start_time: query = query.filter(SensorData.timestamp >= start_time)
    if end_time: query = query.filter(SensorData.timestamp <= end_time)
        
    total_count = await db.scalar(select(func.count()).select_from(query.subquery()))
    query = query.outerjoin(SensorStatus, SensorData.serial_number == SensorStatus.serial_number)
    query = query.with_only_columns(SensorData, SensorStatus.status).order_by(desc(SensorData.timestamp)).offset(skip).limit(limit)
    
    result = await db.execute(query)
    data = []
    for row, status in result.all():
        data.append({
            "id": row.id,
            "serial_number": row.serial_number,
            "timestamp": row.timestamp,
            "server_received_at": row.server_received_at,
            "mode": row.mode,
            "metrics": {
                "temperature": row.temperature,
                "humidity": row.humidity,
                "pressure": row.pressure,
                "air_quality": row.air_quality,
            },
            "location": row.location,
            "status": status or SensorStatusResponse.model_fields['status'].default or "HEALTHY"
        })
    return PaginatedResponse(success=True, data=data, pagination=create_pagination(total=total_count or 0, skip=skip, limit=limit))

@router.get("/status", response_model=PaginatedResponse[SensorStatusResponse])
async def get_sensor_statuses(
    serial_number: Optional[str] = None,
    skip: int = Query(0, ge=0),
    limit: int = Query(10, ge=1, le=100),
    db: AsyncSession = Depends(get_db)
):
    """센서의 최신 상태 목록을 조회합니다."""
    query = select(SensorStatus)
    if serial_number: query = query.filter(SensorStatus.serial_number == serial_number)
    total_count = await db.scalar(select(func.count()).select_from(query.subquery()))
    
    result = await db.execute(query.order_by(SensorStatus.serial_number).offset(skip).limit(limit))
    return PaginatedResponse(success=True, data=result.scalars().all(), pagination=create_pagination(total=total_count or 0, skip=skip, limit=limit))

@router.get("/stats")
async def get_sensor_stats(db: AsyncSession = Depends(get_db)):
    """센서 및 수집된 데이터에 대한 요약 통계를 조회합니다."""
    total_data_points = await db.scalar(select(func.count(SensorData.id)))
    avg_temp = await db.scalar(select(func.avg(SensorData.temperature)))
    avg_humidity = await db.scalar(select(func.avg(SensorData.humidity)))
    
    status_counts = await db.execute(select(SensorStatus.status, func.count(SensorStatus.serial_number)).group_by(SensorStatus.status))
    status_dict = {status.name: count for status, count in status_counts.all()}
    
    return {
        "success": True,
        "data": {
            "total_records": total_data_points or 0,
            "average_temperature": round(avg_temp, 2) if avg_temp else 0.0,
            "average_humidity": round(avg_humidity, 2) if avg_humidity else 0.0,
            "status_summary": {
                "HEALTHY": status_dict.get(SensorStateStatus.HEALTHY.name, 0),
                "FAILURE": status_dict.get(SensorStateStatus.FAILURE.name, 0)
            }
        }
    }
@router.patch("/status/{serial_number}")
async def update_sensor_mode(
    serial_number: str,
    mode: SensorMode,
    db: AsyncSession = Depends(get_db)
):
    """특정 센서의 작동 모드(NORMAL/EMERGENCY)를 업데이트합니다."""
    sensor_status = await db.scalar(select(SensorStatus).filter(SensorStatus.serial_number == serial_number))
    if not sensor_status:
        raise HTTPException(status_code=404, detail="Sensor not found")
    
    sensor_status.mode = mode
    await db.commit()
    return {"success": True, "serial_number": serial_number, "new_mode": mode}
