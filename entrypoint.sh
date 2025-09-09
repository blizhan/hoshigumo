#!/bin/bash
SERVICE=$1
PWD=$(pwd)

if [ "$SERVICE" == "studio" ]; then
    LOCAL_FILES_SERVING_ENABLED=true LABEL_STUDIO_LOCAL_FILES_DOCUMENT_ROOT=/Users/blizhan/data/code/github/hoshigumo/data label-studio start --data-dir $PWD/data/label-studio
elif [ "$SERVICE" == "backend" ]; then
    uv run --env-file ../.env --directory $PWD/sam2_ml gunicorn --bind :${PORT:-9090} --workers ${WORKERS:-1} --threads ${THREADS:-4} --timeout 0 _wsgi:app
else
    echo "Invalid service: $SERVICE"
    exit 1
fi