#!/bin/bash
set -e

# install docker (works for Amazon Linux 2 and Debian/Ubuntu families)
if command -v yum >/dev/null 2>&1; then
  yum update -y || true
  yum install -y docker || true
  systemctl enable --now docker || true
elif command -v apt-get >/dev/null 2>&1; then
  apt-get update -y || true
  apt-get install -y docker.io || true
  systemctl enable --now docker || true
fi

echo "Logging in to GHCR as ${ghcr_username}"
echo "${ghcr_token}" | docker login ghcr.io -u "${ghcr_username}" --password-stdin || true

docker pull ${image}:${image_tag} || true
docker rm -f demo_app || true
docker run -d --name demo_app -p 80:8080 ${image}:${image_tag} || true
