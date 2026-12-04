#!/usr/bin/env bash
set -euo pipefail

PLUGIN_PATH="${1:?plugin_path is required}"
DB_USER="${2:-}"
DB_PASSWORD="${3:-}"
DB_DATABASE="${4:?db_database is required}"
DB_HOSTNAME="${5:?db_hostname is required}"
DB_PORT="${6:?db_port is required}"
DB_AUTH="${7:-}"
PROJECT_NAME="${8:?project_name is required}"
PR_URL="${9:?pr_url is required}"
BACKEND="${10:?backend is required}"
TOKEN="${11:-}"
PROXY_HOST="${12:-}"
PROXY_PORT="${13:-}"
PROXY_USER="${14:-}"
PROXY_PASSWORD="${15:-}"
LOG_LEVEL="${16:-}"
ISSUE_USER="${17:-}"
ISSUE_PASSWORD="${18:-}"
SSL_ENABLED="${19:-}"

ARGS=(
    --db-database "$DB_DATABASE"
    --db-hostname "$DB_HOSTNAME"
    --db-port "$DB_PORT"
    --project-name "$PROJECT_NAME"
    --prurl "$PR_URL"
    --backend "$BACKEND"
)

if [ -n "$TOKEN" ] && [ "$TOKEN" != "None" ]; then
    ARGS+=(--token "$TOKEN")
fi
if [ -n "$DB_USER" ] && [ "$DB_USER" != "None" ]; then
    ARGS+=(--db-user "$DB_USER")
fi
if [ -n "$DB_PASSWORD" ] && [ "$DB_PASSWORD" != "None" ]; then
    ARGS+=(--db-password "$DB_PASSWORD")
fi
if [ -n "$DB_AUTH" ] && [ "$DB_AUTH" != "None" ]; then
    ARGS+=(--db-authentication "$DB_AUTH")
fi
if [ -n "$PROXY_HOST" ] && [ "$PROXY_HOST" != "None" ]; then
    ARGS+=(--proxy-host "$PROXY_HOST")
fi
if [ -n "$PROXY_PORT" ] && [ "$PROXY_PORT" != "None" ]; then
    ARGS+=(--proxy-port "$PROXY_PORT")
fi
if [ -n "$PROXY_USER" ] && [ "$PROXY_USER" != "None" ]; then
    ARGS+=(--proxy-user "$PROXY_USER")
fi
if [ -n "$PROXY_PASSWORD" ] && [ "$PROXY_PASSWORD" != "None" ]; then
    ARGS+=(--proxy-password "$PROXY_PASSWORD")
fi
if [ -n "$LOG_LEVEL" ] && [ "$LOG_LEVEL" != "None" ]; then
    ARGS+=(--log-level "$LOG_LEVEL")
fi
if [ -n "$ISSUE_USER" ] && [ "$ISSUE_USER" != "None" ]; then
    ARGS+=(--issue-user "$ISSUE_USER")
fi
if [ -n "$ISSUE_PASSWORD" ] && [ "$ISSUE_PASSWORD" != "None" ]; then
    ARGS+=(--issue-password "$ISSUE_PASSWORD")
fi
if [ -n "$SSL_ENABLED" ] && [ "$SSL_ENABLED" != "None" ]; then
    ARGS+=(--ssl)
fi

APPTAINER_ARGS=(
    --no-home
    --bind "/shared/$USER:/shared/$USER"
)

if [ -n "${PYCOSHARK_DEV:-}" ]; then
    if [ ! -d "$PYCOSHARK_DEV" ]; then
        echo "ERROR: PYCOSHARK_DEV directory does not exist: $PYCOSHARK_DEV" >&2
        exit 1
    fi
    APPTAINER_ARGS+=(--bind "$PYCOSHARK_DEV:/pycoSHARK:ro" --env PYTHONPATH=/pycoSHARK)
fi

apptainer exec \
    "${APPTAINER_ARGS[@]}" \
    "$PLUGIN_PATH/prshark.sif" \
    python3 /prSHARK/smartshark_plugin.py "${ARGS[@]}"
