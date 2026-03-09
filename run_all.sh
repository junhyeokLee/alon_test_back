#!/bin/bash

# --- ALON IoT System 통합 실행 스크립트 ---
# Docker가 설치되지 않은 환경에서 백엔드와 프론트엔드를 한 번에 실행합니다.

echo "🚀 ALON IoT 시스템 통합 실행을 시작합니다..."

# 1. 포트 8000(백엔드)이 사용 중이면 종료
if lsof -Pi :8000 -sTCP:LISTEN -t >/dev/null ; then
    echo "⚠️  8000번 포트가 이미 사용 중입니다. 기존 프로세스를 종료합니다."
    kill -9 $(lsof -t -i:8000)
fi

# 3. 백엔드 실행 (백그라운드)
echo "📂 백엔드(FastAPI) 준비 중..."
cd backend
if [ ! -d ".venv" ]; then
    python3 -m venv .venv
fi
source .venv/bin/activate
pip install -r requirements.txt > /dev/null
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload > backend.log 2>&1 &
BACKEND_PID=$!
echo "✅ 백엔드 실행 중 (PID: $BACKEND_PID, 로그: backend/backend.log)"

# 서버가 뜰 때까지 잠시 대기 (최대 10초)
echo "⏳ 서버 응답 대기 중..."
for i in {1..10}; do
    if curl -s http://127.0.0.1:8000/api/v1/sensors/stats > /dev/null; then
        echo "✅ 서버 연결 확인!"
        break
    fi
    sleep 1
done

# 4. 테스트 데이터 자동 주입
echo "🧪 테스트 데이터 자동 주입 중..."
python scripts/seed_data.py > /dev/null
echo "✅ 데이터 주입 완료!"

cd ..

# 5. 프론트엔드 실행
echo "📂 프론트엔드(Flutter Web) 실행 중..."
echo "💡 잠시 후 크롬 브라우저가 열립니다. (종료하려면 Ctrl+C를 누르세요)"
cd frontend
flutter pub get > /dev/null
flutter run -d chrome --web-port 3000

# 6. 종료 처리 (Ctrl+C 시 백엔드도 함께 종료)
trap "kill $BACKEND_PID; exit" INT TERM EXIT
