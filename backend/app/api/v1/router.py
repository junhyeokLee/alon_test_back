from fastapi import APIRouter
from app.api.v1 import sensors

api_router = APIRouter()
api_router.include_router(sensors.router, prefix="/sensors", tags=["sensors"])


