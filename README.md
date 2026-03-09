# IoT 환경 데이터 모니터링 시스템 (IoT Monitoring System)

본 프로젝트는 센서 데이터의 안정적 수집, 타임존 처리, 그리고 실시간 모니터링을 위한 IoT 통합 관제 시스템입니다

## 기술 스택 (Tech Stack)

| 구분 | 기술 정보 |
| --- | --- |
| **Backend** | Python 3.11, FastAPI, SQLAlchemy (Async), PostgreSQL, APScheduler |
| **Frontend** | Flutter (Web), Riverpod 3.0, Dio, FL Chart |
| **Infra** | Docker, Docker Compose, Nginx, Shell Script |

---

## 핵심 체크리스트

과제에서 요구하는 핵심 기술적 고민을 아래와 같이 해결하였습니다.

1.  **타임존 혼재 대응**: 모든 입력은 **UTC로 정규화**하고, 출력만 사용자의 **현지 시간**으로 처리합니다. [[상세 설명]](./DESIGN.md#31-타임존-혼재-상황에서의-시간-데이터-처리)
2.  **데이터 유실 없는 수집**: **DB 트랜잭션** 보장 및 데이터 도착 순서 역전 방지 로직을 구현했습니다. [[상세 설명]](./DESIGN.md#32-데이터-유실-없는-수집-lossless-collection)
3.  **배치 데이터 처리**: 단일/배치 통합 수신 엔드포인트 설계 및 **Bulk Insert**를 적용했습니다. [[상세 설명]](./DESIGN.md#33-배치-데이터-처리-batch-processing)
4.  **시스템 운영 기능**: Pydantic을 활용한 지표 검증, MQ 없는 실시간 장애 판별 기능을 추가했습니다. [[상세 설명]](./DESIGN.md#4-환경-제한-사항-대응-및-추가-기능)

---

## 🚀 실행 가이드 (Quick Start)

### [권장] Docker 통합 실행
과제의 핵심 요구사항인 Docker 환경에서의 완벽한 실행을 지원합니다. Docker Desktop이 실행 중인 상태에서 아래 명령어를 입력하세요.

```bash
# 1. 시스템 실행 (백엔드, 프론트엔드, DB, 초기 데이터 주입 통합)
docker compose up -d --build
```

#### **✅ 실행 결과 확인**
모든 컨테이너가 정상적으로 올라오면 아래 주소를 통해 시스템에 접속할 수 있습니다.

*   **웹 대시보드 (Frontend)**: [http://localhost:3000](http://localhost:3000)
*   **API 문서 (Swagger)**: [http://localhost:8000/docs](http://localhost:8000/docs)
*   **백엔드 API 서버**: [http://localhost:8000](http://localhost:8000)

> [!NOTE]
> **데이터 자동 주입**: 실행 시 `alon_iot_seed` 컨테이너가 자동으로 작동하여 테스트 데이터를 DB에 주입합니다. 대시보드 접속 시 즉시 차트와 데이터를 확인하실 수 있습니다. (데이터가 보이지 않을 경우 5~10초 후 새로고침해 주세요.)

---

### 방법 2 로컬 직접 실행 (Docker 미설치 환경)
Docker를 지원하지 않는 환경에서도 명령어 한 줄로 모든 시스템을 실행합니다.

```bash
./run_all.sh
```
- **자동화**: 백엔드 포트 정리 -> 모듈 설치 -> 서버 구동 -> **데이터 자동 주입** -> 프론트엔드 실행
- **대시보드**: [http://localhost:3000](http://localhost:3000) (잠시 후 크롬 브라우저 자동 실행)

---

### [방법 3] 로컬 환경 개별 수동 실행
개발 환경에서 각 컴포넌트를 직접 제어하고 싶을 때 사용합니다. (터미널 2개 필요)

#### **[터미널 1] 백엔드 (FastAPI)**
```bash
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

#### **[터미널 2] 프론트엔드 (Flutter Web)**
```bash
cd frontend
flutter pub get
flutter run -d chrome --web-port 3000
```

---

### 🛠 문제 해결 (Troubleshooting)

| 현상 | 원인 및 해결 방법 |
| --- | --- |
| `command not found: docker` | Docker Desktop이 설치되지 않았거나 실행 중이 아닙니다. |
| `Address already in use` | 이전 프로세스가 종료되지 않아 8000번 포트를 점유 중입니다.<br>`kill -9 $(lsof -t -i:8000)` 명령어로 종료 후 재시도하세요. |
| `XMLHttpRequest onError` | 백엔드 서버가 꺼져 있습니다. [터미널 1]이 정상 실행 중인지 확인하세요. |
| `zsh: command not found: #` | 주석(#)까지 복사하지 마시고 명령어 부분만 입력하세요. |

---

## 🔍 데이터 확인 및 추가 테스트

시스템 실행 후 평가를 위해 추가적으로 데이터를 주입하거나 확인하는 방법입니다.

### 1. 다이나믹 테스트 데이터 주입 (CLI)
이미 실행 중인 상태에서 새로운 데이터를 더 추가하고 싶다면 아래 명령어를 입력하세요. **매 실행 시마다 랜덤한 센서 값과 고유 시리얼 번호가 생성**되어 대시보드에 실시간으로 반영됩니다.
```bash
docker compose up seed
```

### 2. Swagger UI를 통한 수동 직접 주입
1. [http://localhost:8000/docs](http://localhost:8000/docs) 접속
2. `POST /api/v1/sensors/data` -> **Try it out** 클릭
3. 아래 JSON을 붙여넣고 **Execute** 클릭하여 타임존 처리 및 유효성 검증 로직을 실시간으로 테스트할 수 있습니다.
```json
[
  {
    "serialNumber": "SN-ALON-TEST-99",
    "timestamp": "2024-03-09T20:00:00Z",
    "metrics": {"temperature": 28.5, "humidity": 60, "pressure": 1012, "airQuality": 25},
    "location": {"lat": 37.56, "lng": 126.97},
    "mode": "NORMAL"
  }
]
```

### 3. 결과 확인
- **프론트엔드**: 크롬 창을 새로고침하면 상단 통계 수치와 하단 센서 카드가 나타납니다.
- **응급 모드**: `SN-ALON-002` 데이터는 `EMERGENCY` 모드이므로 대시보드 상단에 보라색(보통) 또는 빨간색(장애) 안내가 나타납니다.

---

---
**설계 및 구현 상세 내역은 [DESIGN.md](./DESIGN.md)를 참조해 주세요.**
