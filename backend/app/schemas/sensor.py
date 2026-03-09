from pydantic import BaseModel, Field, field_validator
from typing import Optional, Dict, Any, Union, List
from datetime import datetime
from app.models.sensor import SensorMode, SensorStateStatus
from dateutil.parser import parse as parse_date
import pytz
import logging

logger = logging.getLogger(__name__)

class LocationData(BaseModel):
    lat: float = Field(..., ge=-90, le=90)
    lng: float = Field(..., ge=-180, le=180)

class SensorMetrics(BaseModel):
    temperature: float
    humidity: float
    pressure: float
    air_quality: int

class SensorDataCreate(BaseModel):
    serial_number: str = Field(..., min_length=1, description="고유 센서 시리얼 번호")
    timestamp: str 
    mode: SensorMode
    temperature: float = Field(..., ge=-100, le=100, description="섭씨 온도")
    humidity: float = Field(..., ge=0, le=100, description="습도 백분율")
    pressure: float = Field(..., ge=0, le=2000, description="대기압 (hPa)")
    location: LocationData = Field(..., description="GPS 좌표")
    air_quality: int = Field(..., ge=0, le=1000, description="대기질 지수")

    @field_validator('timestamp')
    @classmethod
    def normalize_timestamp(cls, v: str) -> datetime:
        """
        들어오는 타임스탬프 문자열(UTC 또는 KST)을 파싱하여
        일관된 UTC datetime 객체로 변환합니다.
        """
        try:
            # parse_date handles various ISO formats, including aware and naive
            dt = parse_date(v)
            if dt.tzinfo is None:
                # 오프셋이 없는 경우 UTC로 간주합니다.
                dt = pytz.utc.localize(dt)
            else:
                # Convert explicitly to UTC
                dt = dt.astimezone(pytz.utc)
            return dt
        except Exception:
            raise ValueError("유효하지 않은 타임스탬프 형식입니다. ISO8601 형식을 사용해야 합니다.")

class SensorDataResponse(BaseModel):
    id: int
    serial_number: str
    timestamp: datetime
    server_received_at: datetime
    mode: SensorMode
    metrics: SensorMetrics
    location: LocationData
    status: SensorStateStatus
    
    class Config:
        from_attributes = True

class SensorStatusResponse(BaseModel):
    serial_number: str
    last_received_at: datetime
    mode: SensorMode
    status: SensorStateStatus

    class Config:
        from_attributes = True
