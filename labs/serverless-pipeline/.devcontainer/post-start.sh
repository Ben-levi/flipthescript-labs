#!/usr/bin/env bash
# רץ בכל הפעלה של ה-Codespace: מוודא ש-Floci רץ.
set -uo pipefail

FLOCI_IMAGE="floci/floci:2.6.0"

for _ in $(seq 1 30); do docker info >/dev/null 2>&1 && break; sleep 1; done

if docker ps -a --format '{{.Names}}' | grep -qx floci; then
  docker start floci >/dev/null
else
  docker run -d --name floci --restart unless-stopped \
    -p 4566:4566 \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v floci-data:/app/data \
    -e FLOCI_STORAGE_MODE=persistent \
    -u root \
    "$FLOCI_IMAGE" >/dev/null
fi

for _ in $(seq 1 60); do
  curl -fs http://localhost:4566/_localstack/health >/dev/null && break
  sleep 1
done

# הורדה מוקדמת של סביבת הריצה של Lambda, כדי שאתגר 5 ירוץ מהר
(docker image inspect public.ecr.aws/lambda/python:3.12 >/dev/null 2>&1 \
  || docker pull -q public.ecr.aws/lambda/python:3.12 >/dev/null 2>&1) &
