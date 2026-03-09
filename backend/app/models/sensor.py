from sqlalchemy import Column, Integer, String, Float, DateTime, Enum as SQLEnum, JSON
from sqlalchemy.sql import func
import enum
from app.db.database import Base

class SensorMode(enum.Enum):
    NORMAL = "NORMAL"
    EMERGENCY = "EMERGENCY"

class SensorStateStatus(enum.Enum):
    HEALTHY = "HEALTHY"
    FAILURE = "FAILURE"

class SensorData(Base):
    __tablename__ = "sensor_data"

    id = Column(Integer, primary_key=True, index=True)
    serial_number = Column(String, index=True, nullable=False)
    timestamp = Column(DateTime(timezone=True), index=True, nullable=False) # 센서 생성 시간 (UTC)
    server_received_at = Column(DateTime(timezone=True), default=func.now(), nullable=False)
    mode = Column(SQLEnum(SensorMode), nullable=False)
    temperature = Column(Float)
    humidity = Column(Float)
    pressure = Column(Float)
    location = Column(JSON) # 예: {"lat": 37.5665, "lng": 126.9780}
    air_quality = Column(Integer)

class SensorStatus(Base):
    """
    각 센서의 최신 상태를 추적하여 HEALTHY(정상) vs FAILURE(장애)를 빠르게 판단합니다.
    """
    __tablename__ = "sensor_status"

    serial_number = Column(String, primary_key=True, index=True)
    last_received_at = Column(DateTime(timezone=True), nullable=False)
    mode = Column(SQLEnum(SensorMode), nullable=False)
    status = Column(SQLEnum(SensorStateStatus), default=SensorStateStatus.HEALTHY, nullable=False)
