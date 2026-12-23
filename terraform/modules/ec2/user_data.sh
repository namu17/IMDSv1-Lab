#!/bin/bash
set -euxo pipefail

dnf install -y python3-pip
pip3 install flask requests

mkdir -p /opt/app
cat > /opt/app/app.py << 'APP_EOF'
${app_code}
APP_EOF

cat > /etc/systemd/system/app.service << 'UNIT_EOF'
[Unit]
Description=IMDSv1 lab vulnerable app
After=network-online.target
Wants=network-online.target

[Service]
Environment=APP_PORT=${app_port}
WorkingDirectory=/opt/app
ExecStart=/usr/bin/python3 /opt/app/app.py
Restart=always

[Install]
WantedBy=multi-user.target
UNIT_EOF

systemctl daemon-reload
systemctl enable --now app.service