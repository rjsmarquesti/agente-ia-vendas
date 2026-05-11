FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    APP_HOME=/app \
    START_CMD="python setup/test_agent.py"

WORKDIR ${APP_HOME}

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        curl \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY . ${APP_HOME}

RUN mkdir -p /app/data

VOLUME ["/app/data"]

CMD ["sh", "-c", "${START_CMD}"]
