#!/bin/bash
ufw --force reset
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp comment 'SSH'
ufw allow 80/tcp comment 'HTTP'
ufw allow 443/tcp comment 'HTTPS'
ufw allow 54321/tcp comment 'Quantum Panel'
ufw allow 54322/tcp comment 'Atlantis Dashboard'
ufw allow 8081/tcp comment 'Core API'
for p in 8443 2053 1080 8080 2096; do ufw allow $p/tcp; done
ufw --force enable
ufw reload
echo "✅ Quantum Firewall activated"
