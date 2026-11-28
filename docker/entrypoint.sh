#!/usr/bin/env bash
set -euo pipefail

POSTGRES_USER="${POSTGRES_USER:-postgres}"
POSTGRES_PASSWORD="${POSTGRES_PASSWORD:-postgres}"
POSTGRES_DB="${POSTGRES_DB:-equipos_lab}"
PGDATA="${PGDATA:-/var/lib/postgresql/data}"

export DATABASE_URL="${DATABASE_URL:-postgresql://${POSTGRES_USER}:${POSTGRES_PASSWORD}@127.0.0.1:5432/${POSTGRES_DB}}"

PG_BIN="$(dirname "$(find /usr/lib/postgresql -maxdepth 3 -name initdb | head -n 1)")"
if [ -z "$PG_BIN" ]; then
    echo "ERROR: No se encontraron los binarios de PostgreSQL." >&2
    exit 1
fi

mkdir -p "$PGDATA" /var/run/postgresql /var/log/postgresql
chown -R postgres:postgres "$PGDATA" /var/run/postgresql /var/log/postgresql
chmod 700 "$PGDATA"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
    echo "[entrypoint] Inicializando base de datos PostgreSQL en $PGDATA..."
    su -s /bin/bash postgres -c "\"$PG_BIN/initdb\" -D \"$PGDATA\" --username=postgres --encoding=UTF8 --auth-local=trust --auth-host=scram-sha-256"
fi

echo "[entrypoint] Iniciando PostgreSQL..."
su -s /bin/bash postgres -c "\"$PG_BIN/pg_ctl\" -D \"$PGDATA\" -o \"-c listen_addresses='127.0.0.1'\" -l /var/log/postgresql/postgresql.log -w start"

until pg_isready -h 127.0.0.1 -p 5432 -U postgres >/dev/null 2>&1; do
    sleep 0.5
done

echo "[entrypoint] Configurando usuario y base de datos '$POSTGRES_DB'..."
su -s /bin/bash postgres -c "psql -v ON_ERROR_STOP=1 --username postgres" <<-EOSQL
    DO \$\$
    BEGIN
        IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = '${POSTGRES_USER}') THEN
            EXECUTE format('CREATE ROLE %I WITH SUPERUSER LOGIN PASSWORD %L', '${POSTGRES_USER}', '${POSTGRES_PASSWORD}');
        ELSE
            EXECUTE format('ALTER ROLE %I WITH PASSWORD %L', '${POSTGRES_USER}', '${POSTGRES_PASSWORD}');
        END IF;
    END
    \$\$;
EOSQL

DB_EXISTS="$(su -s /bin/bash postgres -c "psql -tAc \"SELECT 1 FROM pg_database WHERE datname='${POSTGRES_DB}'\"" | tr -d '[:space:]')"
if [ "$DB_EXISTS" != "1" ]; then
    su -s /bin/bash postgres -c "createdb -O \"${POSTGRES_USER}\" \"${POSTGRES_DB}\""
fi

echo "[entrypoint] Verificando tablas de la base de datos..."
python -c "from app.database import Base, engine; import app.models; Base.metadata.create_all(bind=engine)"

SEED_FILE="${SEED_FILE:-/app/docker/seed.sql}"
if [ -f "$SEED_FILE" ]; then
    ROW_COUNT="$(su -s /bin/bash postgres -c "psql -tAc \"SELECT COUNT(*) FROM equipos\" --dbname \"${POSTGRES_DB}\"" | tr -d '[:space:]')"
    if [ "$ROW_COUNT" = "0" ]; then
        echo "[entrypoint] Tabla 'equipos' vacía. Ejecutando datos de prueba desde $SEED_FILE..."
        tr -d '\r' < "$SEED_FILE" | su -s /bin/bash postgres -c "psql -v ON_ERROR_STOP=1 --username \"${POSTGRES_USER}\" --dbname \"${POSTGRES_DB}\""
        NEW_COUNT="$(su -s /bin/bash postgres -c "psql -tAc \"SELECT COUNT(*) FROM equipos\" --dbname \"${POSTGRES_DB}\"" | tr -d '[:space:]')"
        echo "[entrypoint] Seed completado ($NEW_COUNT registros en 'equipos')."
    else
        echo "[entrypoint] La tabla 'equipos' ya tiene $ROW_COUNT registros; se omite $SEED_FILE."
    fi
fi

cleanup() {
    echo "[entrypoint] Deteniendo servicios..."
    if [ -n "${NGINX_PID:-}" ]; then kill -TERM "$NGINX_PID" 2>/dev/null || true; fi
    if [ -n "${UVICORN_PID:-}" ]; then kill -TERM "$UVICORN_PID" 2>/dev/null || true; fi
    su -s /bin/bash postgres -c "\"$PG_BIN/pg_ctl\" -D \"$PGDATA\" -m fast stop" 2>/dev/null || true
    exit 0
}
trap cleanup SIGTERM SIGINT

echo "[entrypoint] Iniciando Backend FastAPI en puerto 8000..."
uvicorn app.main:app --host 0.0.0.0 --port 8000 &
UVICORN_PID=$!

echo "[entrypoint] Iniciando Nginx (8001=Sonnet, 8002=Opus, 8003=Argon)..."
nginx -g "daemon off;" &
NGINX_PID=$!

set +e
wait -n "$UVICORN_PID" "$NGINX_PID"
EXIT_CODE=$?
set -e
echo "[entrypoint] Un proceso terminó con código $EXIT_CODE. Cerrando contenedor..."
cleanup
exit "$EXIT_CODE"
