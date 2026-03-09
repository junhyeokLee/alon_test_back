import os
import requests
import json
import time
from datetime import datetime, timezone

import random

# API 서버 주소 (환경 변수 또는 로컬 기본값)
BASE_URL = os.getenv("BASE_URL", "http://127.0.0.1:8000/api/v1")

def seed_sensors():
    print("🚀 다이나믹 테스트 데이터 주입을 시작합니다...")
    
    # 1. 랜덤 센서 데이터 생성
    mock_data = []
    # 5개의 랜덤 센서 데이터 생성
    for i in range(1, 6):
        sn_suffix = random.randint(100, 999)
        mode = random.choice(["NORMAL", "NORMAL", "NORMAL", "EMERGENCY"]) # NORMAL 확률 높게
        
        mock_data.append({
            "serial_number": f"SN-DYN-{sn_suffix}",
            "timestamp": datetime.now(timezone.utc).isoformat(),
            "temperature": round(random.uniform(15.0, 35.0), 1),
            "humidity": round(random.uniform(30.0, 80.0), 1),
            "pressure": round(random.uniform(1000.0, 1020.0), 1),
            "air_quality": random.randint(1, 100),
            "location": {
                "lat": round(random.uniform(33.0, 38.0), 4),
                "lng": round(random.uniform(124.0, 130.0), 4)
            },
            "mode": mode
        })

    try:
        # 데이터 전송 (POST /sensors/data)
        response = requests.post(
            f"{BASE_URL}/sensors/data",
            json=mock_data
        )
        
        if response.status_code in [200, 201]:
            print("✅ 데이터 주입 성공!")
            print(f"결과: {response.json()}")
            print("\n이제 프론트엔드 대시보드에서 새로고침을 해주세요.")
        else:
            print(f"❌ 데이터 주입 실패 (상태 코드: {response.status_code})")
            print(f"에러 메시지: {response.text}")
            
    except requests.exceptions.ConnectionError:
        print("❌ 서버에 연결할 수 없습니다. 백엔드 서버가 켜져 있는지 확인하세요 (http://127.0.0.1:8000)")

if __name__ == "__main__":
    seed_sensors()
