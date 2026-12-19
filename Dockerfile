# The image packages Telegram's upstream Bot API server; this project adds Python + FFmpeg.
FROM aiogram/telegram-bot-api:latest

USER root
WORKDIR /app

RUN apk add --no-cache python3 py3-pip py3-virtualenv ffmpeg ca-certificates \
    && virtualenv /opt/venv

ENV PATH="/opt/venv/bin:${PATH}" \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    DATA_DIR=/var/data \
    LOCAL_BOT_API=1 \
    TELEGRAM_API_BASE_URL=http://127.0.0.1:8081/bot \
    TELEGRAM_FILE_BASE_URL=http://127.0.0.1:8081/file/bot

COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r /app/requirements.txt

COPY . /app
RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["/bin/sh", "/app/entrypoint.sh"]
