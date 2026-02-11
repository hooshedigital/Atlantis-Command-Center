#!/bin/bash
# 🌊 Atlantis Quantum Healer
LOG="/var/log/atlantis-healer.log"
echo "[$(date)] 🩺 Healer started" >> $LOG
systemctl is-active xray-v2ray.service || systemctl restart xray-v2ray.service
systemctl is-active x-ui || systemctl restart x-ui
systemctl is-active nginx || systemctl restart nginx
for p in 443 8443 54321; do
  ss -tulpn | grep -q ":$p" || systemctl restart xray-v2ray.service
done
