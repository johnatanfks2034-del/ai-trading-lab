FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 && rm -rf /var/lib/apt/lists/*

ENV PYTHONUNBUFFERED=1 \
    PORT="8787"

WORKDIR /app

COPY app.tar.gz .
RUN tar -xzf app.tar.gz && rm app.tar.gz && \
    chmod +x /app/start_cloud.sh && \
    mkdir -p /app/logs /app/results /app/data && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

EXPOSE 8787

CMD ["/bin/sh", "/app/start_cloud.sh"]
