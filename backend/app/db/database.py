import os
from sqlalchemy.ext.asyncio import create_async_engine, async_sessionmaker, AsyncSession
from sqlalchemy.orm import declarative_base

# Docker 없이 로컬에서 테스트하기 편하도록 기본적으로 SQLite를 사용합니다.
DATABASE_URL = os.getenv("DATABASE_URL", "sqlite+aiosqlite:///./iot_data.db")

# SQLite에서 멀티 스레드 사용을 허용하기 위한 connect_args 추가
engine_kwargs = {"echo": False}
if DATABASE_URL.startswith("sqlite"):
    engine_kwargs["connect_args"] = {"check_same_thread": False}

engine = create_async_engine(DATABASE_URL, **engine_kwargs)
AsyncSessionLocal = async_sessionmaker(engine, class_=AsyncSession, expire_on_commit=False)

Base = declarative_base()

async def get_db():
    async with AsyncSessionLocal() as session:
        yield session
