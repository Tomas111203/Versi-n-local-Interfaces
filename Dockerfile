# Imagen única: PostgreSQL + Backend FastAPI + Nginx (3 interfaces)
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    POSTGRES_USER=postgres \
    POSTGRES_PASSWORD=postgres \
    POSTGRES_DB=equipos_lab \
    PGDATA=/var/lib/postgresql/data

WORKDIR /app

# Instalar PostgreSQL, Nginx y dependencias de compilación para psycopg2
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    postgresql \
    postgresql-client \
    nginx \
    && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/nginx/sites-enabled/default /etc/nginx/conf.d/default.conf

# Instalar dependencias Python del backend único
COPY backend-gemini-4-argon/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Copiar código del backend único
COPY backend-gemini-4-argon/app /app/app
COPY backend-gemini-4-argon/templates /app/templates

# Copiar las 3 interfaces estáticas (sin modificar los archivos originales del host)
COPY ["./-Interfaz-Claude-Sonnet-5.5/Proyecto-Investigacion-Sonnet/frontend", "/var/www/sonnet"]
COPY ["Interfaz-Opus-5.5/Proyecto-Investigacion-Opus/frontend", "/var/www/opus"]
COPY ["Investigacion-Interfaz-Gemini-4-Argon/Proyecto-Investigacion-Argon/index.html", "/var/www/argon/index.html"]
COPY ["Investigacion-Interfaz-Gemini-4-Argon/Proyecto-Investigacion-Argon/css", "/var/www/argon/css"]
COPY ["Investigacion-Interfaz-Gemini-4-Argon/Proyecto-Investigacion-Argon/js", "/var/www/argon/js"]

# Reemplazar URLs de Fly.io por /api/equipos únicamente dentro de la imagen
RUN sed -i "s|https://backend-sonnet-5-5.fly.dev/api/equipos|/api/equipos|g" /var/www/sonnet/js/app.js \
    && sed -i "s|https://backend-opus-5-5.fly.dev/api/equipos|/api/equipos|g" /var/www/opus/js/api.js \
    && sed -i "s|https://backend-gemini-4-argon.fly.dev|/api/equipos|g" /var/www/argon/js/api.js \
    && ! grep -rn "fly\.dev" /var/www/

# Copiar configuración de Nginx, seed SQL y script de arranque
COPY docker/nginx.conf /etc/nginx/conf.d/interfaces.conf
COPY docker/seed.sql /app/docker/seed.sql
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh /etc/nginx/conf.d/interfaces.conf /app/docker/seed.sql \
    && chmod +x /usr/local/bin/entrypoint.sh

# Puertos:
# 8000 -> Backend FastAPI (API + /docs + /health)
# 8001 -> Interfaz Claude Sonnet 5.5
# 8002 -> Interfaz Opus 5.5
# 8003 -> Interfaz Gemini 4 Argon
EXPOSE 8000 8001 8002 8003

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
