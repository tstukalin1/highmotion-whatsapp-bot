#!/bin/sh
# Fix permissions on the mounted volume, then start the app as appuser.
# Railway mounts volumes as root after image build, so chown is needed at runtime.
mkdir -p /data/bookings /data/qr_images
chown -R appuser:appgroup /data
exec gosu appuser uvicorn app.main:app --host 0.0.0.0 --port "${PORT:-8000}"
