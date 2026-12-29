#!/bin/bash
set -euo pipefail
exec > >(tee /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1

dnf install -y nginx

TOKEN=$(curl -sS -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
INSTANCE_ID=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -sS -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)

cat << HTML > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>AWS CI/CD Lab</title>
</head>
<body>
  <h1>Desplegado con GitHub Actions + Terraform</h1>
  <p><strong>Instancia:</strong> ${INSTANCE_ID}</p>
  <p><strong>Zona de disponibilidad:</strong> ${AZ}</p>
  <p><strong>Hostname:</strong> $(hostname)</p>
</body>
</html>
HTML

systemctl enable --now nginx
