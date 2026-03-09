from fastapi import FastAPI
from contextlib import asynccontextmanager
from apscheduler.schedulers.asyncio import AsyncIOScheduler
from app.api.v1.router import api_router
from app.tasks.sensor_checker import check_sensor_status
from app.db.database import engine, Base
import asyncio

scheduler = AsyncIOScheduler()

async def create_tables():
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.create_all)

@asynccontextmanager
async def lifespan(app: FastAPI):
    # 시작 시: 자동 DB 테이블 생성
    await create_tables()
    
    # 시작 시: 스케줄러 시작
    scheduler.add_job(check_sensor_status, 'interval', seconds=5) # 10초 응급 제한을 잡기 위해 빈번하게 실행
    scheduler.start()
    yield
    # 종료 시: 스케줄러 중단
    scheduler.shutdown()


from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(title="Alon IoT API", description="IoT Sensor Monitoring API", version="1.0.0", lifespan=lifespan)

# Allow CORS for local frontend testing (e.g. Flutter web on random ports)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(api_router, prefix="/api/v1")

@app.get("/")
async def root():
    return {"message": "Alon IoT API가 실행 중입니다."}

