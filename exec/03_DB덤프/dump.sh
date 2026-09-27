#!/usr/bin/env bash
# 운영(또는 개발) DB 덤프를 만든다. EC2 서버에서 실행한다.
#
#   bash exec/03_DB덤프/dump.sh prod          # → exec/03_DB덤프/fit_prod_YYYYMMDD_schema.sql, fit_prod_YYYYMMDD.dump
#   bash exec/03_DB덤프/dump.sh dev
#
# 만드는 파일
#   <이름>_schema.sql   스키마만(DDL). 사람이 읽고 ERD 를 그릴 때 쓴다
#   <이름>_service.sql  사용자·자소서·면접 등 서비스 표 데이터 (민감 정보 제외 옵션은 아래)
#   <이름>.dump         전체 DB (pg_dump custom 포맷, 압축). 복원은 README.md 참고
#
# 비밀번호는 컨테이너 안 postgres 가 로컬 소켓으로 붙으므로 필요 없다.
set -euo pipefail

ENV_NAME="${1:-prod}"
[ "$ENV_NAME" = prod ] || [ "$ENV_NAME" = dev ] || { echo "사용법: $0 [prod|dev]"; exit 1; }

HERE="$(cd "$(dirname "$0")" && pwd)"
INFRA="$HERE/../../infra"
ENV_FILE="$INFRA/.env.$ENV_NAME"
[ -f "$ENV_FILE" ] || { echo "$ENV_FILE 가 없습니다"; exit 1; }

DB=$(grep -E '^POSTGRES_DB=' "$ENV_FILE" | cut -d= -f2- | tr -d '\r'); DB=${DB:-company_analysis}
US=$(grep -E '^POSTGRES_USER=' "$ENV_FILE" | cut -d= -f2- | tr -d '\r'); US=${US:-ssafy}
DC="docker compose --env-file $ENV_FILE -f $INFRA/docker-compose.yml"
NAME="fit_${ENV_NAME}_$(date +%Y%m%d)"

pgdump() { $DC exec -T postgres pg_dump -U "$US" -d "$DB" "$@"; }

echo "[1/3] 스키마"
pgdump --schema-only --no-owner --no-privileges > "$HERE/${NAME}_schema.sql"

echo "[2/3] 서비스 데이터 (계정·자소서·면접·검토 방)"
pgdump --data-only --no-owner --column-inserts \
  -t users -t cover_letter -t cover_letter_item -t agent_room -t agent_message \
  -t ai_job_contexts -t interview_session -t interview_item -t interview_feedback_point \
  -t flyway_schema_history > "$HERE/${NAME}_service.sql"

echo "[3/3] 전체 (custom 포맷, 압축)"
pgdump -Fc --no-owner --no-privileges > "$HERE/${NAME}.dump"

ls -lh "$HERE"/${NAME}*
echo "완료. GitLab 에는 _schema.sql · _service.sql 을 올리고, .dump 는 용량을 보고 GitLab LFS 또는 공유 드라이브에 둔다."
