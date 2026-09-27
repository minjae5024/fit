# DB 덤프

| 항목 | 값 |
|---|---|
| DBMS | PostgreSQL 18 (`--locale-provider=icu --icu-locale=ko-KR --encoding=UTF8`) |
| DB · 계정 | `company_analysis` · `ssafy` |
| 스키마 버전 | Flyway V34 (`flyway_schema_history` 포함) |
| 기준 | `main` 운영 DB (`ca-prod`) |

## 파일

| 파일 | 내용 | 용도 |
|---|---|---|
| `fit_prod_<날짜>_schema.sql` | 스키마만 (DDL) | 구조 확인·ERD |
| `fit_prod_<날짜>_service.sql` | 서비스 표 데이터 (계정·자소서·면접·검토 방) | 시연 데이터 확인 |
| `fit_prod_<날짜>.dump` | **전체 DB** (기업·지표·뉴스·RAG 근거 약 1,019만 행 포함, custom 포맷 압축) | 그대로 복원 |
| `dump.sh` | 위 세 파일을 만드는 스크립트 | 서버에서 실행 |

> 덤프에는 가입 계정의 이메일·비밀번호 해시가 들어 있다. 외부 공개 저장소에는 올리지 않는다.

## 만들기 (EC2)

```bash
cd /home/ubuntu/app
bash exec/03_DB덤프/dump.sh prod
```

## 복원

**전체 복원 (권장)**: 빈 DB 에 그대로 넣는다. Flyway 기록이 함께 들어가므로 백엔드가 기동할 때 마이그레이션을 다시 하지 않는다.

```bash
# 1) DB 만 먼저 띄운다
cd infra && docker compose --env-file .env.local up -d postgres

# 2) 복원 (컨테이너 이름은 docker ps 로 확인. 로컬은 ca-local-postgres-1)
docker cp fit_prod_<날짜>.dump ca-local-postgres-1:/tmp/fit.dump
docker exec ca-local-postgres-1 pg_restore -U ssafy -d company_analysis --no-owner --no-privileges -j 4 /tmp/fit.dump

# 3) 나머지 기동
docker compose --env-file .env.local up -d
```

**스키마 + 서비스 데이터만**:

```bash
docker exec -i ca-local-postgres-1 psql -U ssafy -d company_analysis < fit_prod_<날짜>_schema.sql
docker exec -i ca-local-postgres-1 psql -U ssafy -d company_analysis < fit_prod_<날짜>_service.sql
```

기업 데이터를 채우려면 이어서 시드를 적재한다. 방법은 [포팅 매뉴얼 8장](../01_포팅매뉴얼.md#8-데이터-적재)에 있다.

**덤프 없이 처음부터**:
1. 백엔드를 기동한다. Flyway 가 V1~V34 로 스키마를 만든다.
2. 시드 CSV(`data/curated/seed`)를 적재한다.
3. RAG 근거는 `data/scripts/load_rag_data.sh` 로 적재한다.
