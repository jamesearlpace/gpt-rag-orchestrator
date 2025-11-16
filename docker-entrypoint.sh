#!/bin/bash
set -e

# Copy mounted Azure credentials to container's home directory
if [ -d /host-azure ]; then
    mkdir -p /root/.azure
    cp -r /host-azure/* /root/.azure/ 2>/dev/null || true
    chmod -R 600 /root/.azure/* 2>/dev/null || true
fi

# Start the application
cd /app/src
exec uvicorn main:app --host 0.0.0.0 --port 80
