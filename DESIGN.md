# IoT 환경 데이터 모니터링 시스템 설계서 (Design Document)

본 문서는 채용 과제 제출용 설계 문서로, 백엔드 API 명세, 데이터베이스 스키마, 그리고 프론트엔드 설계안을 담고 있습니다.

---

## 1. 백엔드 (Backend) 설계

### 1.1 API 명세서 (API Specification)

모든 API는 `/api/v1` 경로를 접두사로 사용하며, 명세서 요구사항에 따른 정확한 JSON 포맷을 반환합니다.

| 기능 | 메소드 | 엔드포인트 | 중요 파라미터 | 비고 |
| --- | --- | --- | --- | --- |
| **데이터 수집** | `POST` | `/sensors/data` | JSON (Object/Array) | 단일/배치 동시 지원, 타임존 UTC 정규화 |
| **시계열 조회** | `GET` | `/sensors/data` | `serial_number`, `startTime`, `endTime`, `mode` | 필터링 및 페이지네이션 지원 |
| **전체 상태 조회** | `GET` | `/sensors/status` | `skip`, `limit` | 센서별 건강 상태 및 마지막 수신 시간 |
| **모드 원격 제어** | `PATCH` | `/sensors/status/{sn}` | `mode` (NORMAL/EMERGENCY) | 센서 설정 모드 실시간 변경 |
| **요약 통계** | `GET` | `/sensors/stats` | N/A | 평균 지표 및 상태별 센서 수 요약 |

### 1.2 데이터베이스 스키마 (Database Schema)

SQLAlchemy ORM을 사용하며 실무적인 수준의 데이터 정합성을 확보했습니다.

- **`sensor_data` (시계열 데이터)**
  - `id` (PK), `serial_number` (Index), `timestamp` (정규화된 UTC 시간)
  - `server_received_at` (서버 수집 시점), `mode` (Enum)
  - `temperature`, `humidity`, `pressure`, `air_quality`
  - `location` (JSON 타입 - lat/lng 보관)
- **`sensor_status` (센서 메타 정보)**
  - `serial_number` (PK), `last_received_at` (최종 수신)
  - `status` (**HEALTHY** / **FAILURE**), `mode` (현재 작동 모드)

---

## 2. 프론트엔드 (Frontend) 설계

### 2.1 상태 관리 (Riverpod 3.0)
- **Notifier**: 사용자 필터 상태(검색어, 기간 등) 관리
- **FutureProvider**: API 비동기 데이터 페칭 및 자동 캐싱 처리
- **Refresh Control**: 10초 주기로 상단 통계 데이터를 무효화(invalidate)하여 자동 갱신

### 2.2 UI/UX 디자인 전략
- **Material 3**: 최신 구글 디자인 시스템 적용 (Seed Color: Purple/Teal)
- **시각화**: `fl_chart`를 활용한 데이터 요약 파이 차트 제공
- **사용자 편의**: 서버의 UTC 시간을 브라우저의 로컬 시간대로 실시간 변환 렌더링

---

## 3. 핵심 요구사항 구현 상세 (Evaluation Focus)

지원자로서 과제 핵심 평가 요소에 대해 다음과 같이 기술적으로 대응했습니다.

### 3.1 타임존 혼재 상황에서의 시간 데이터 처리
데이터의 일관성을 위해 **"Normalize at Ingest, Localize at Display"** 원칙을 고수합니다.
- **백엔드 (Normalization)**: 
  - `SensorDataCreate` 스키마의 `field_validator`를 통해 모든 입력 `timestamp`를 강제 검사합니다.
  - `dateutil.parser`를 사용하여 `2024-03-09T12:00:00+09:00` (KST)와 `2024-03-09T03:00:00Z` (UTC)를 모두 식별하고, 내부적으로 **UTC**로 변환하여 저장합니다.
- **프론트엔드 (Localization)**: 
  - 서버로부터 받은 UTC 데이터를 `DateTime.toLocal()`을 사용하여 사용자의 브라우저/기기 타임존으로 자동 변환하여 렌더링합니다.

### 3.2 데이터 유실 없는 수집 (Lossless Collection)
운영 안정성을 위해 데이터 적재의 **원자성(Atomicity)**과 **멱등성(Idempotency)**을 보장합니다.
- **트랜잭션 관리**: `AsyncSession`의 Context Manager를 활용하여 '시계열 데이터 삽입'과 '센서 최신 상태 갱신'을 하나의 트랜잭션으로 묶어 처리합니다. 예외 발생 시 `rollback()`을 수행하여 데이터 정합성을 유지합니다.
- **동시성 및 순서 제어**: 
  - `with_for_update()`를 사용하여 센서 상태 업데이트 시 행 잠금(Row Lock)을 수행하여 정합성을 보장합니다.
  - 네트워크 지연 등으로 과거 데이터가 늦게 도착할 경우, 현재 저장된 최신 시간(`last_received_at`)보다 낮은 데이터는 상태를 갱신하지 않도록 방어 로직을 구현했습니다.

### 3.3 배치 데이터 처리 (Batch Processing)
효율적인 데이터 수집을 위해 단일 요청과 대량 요청을 동일하게 처리합니다.
- **유연한 엔드포인트**: `Union[SensorDataCreate, List[SensorDataCreate]]` 타입을 사용하여 클라이언트가 배열 형태의 데이터를 보내더라도 백엔드에서 자동으로 리스트로 정규화하여 처리합니다.
- **성능 최적화**: 벌크 인서트(`db.add_all()`) 및 시리얼 번호별 그룹화(Grouping)를 통해 단일 요청 내에서 중복되는 상태 업데이트 쿼리를 최소화했습니다.

---

## 4. 환경 제한 사항 대응 및 추가 기능
- **MQ 미사용 실시간 감시**: `APScheduler`를 활용하여 매 5초마다 DB를 스캔하고 기기별 전송 주기(10초/600초)를 체크하여 장애 여부를 즉시 판별합니다.
- **데이터 유효성 검증**: Pydantic `Field` (ge, le)를 통해 온도, 습도, 대기질 등의 지표가 물리적으로 유효한 범위 내에 있는지 엄격하게 검증합니다.
- **운영 로깅**: Python `logging` 모듈과 전역 `Exception Handler`를 통해 발생한 모든 에러를 추적 가능한 형태로 기록합니다.

---
**이 문서는 프로젝트의 명세와 설계를 입증하기 위해 작성되었습니다.**
