#!/bin/bash
# 🌊 Atlantis Quantum Force - Unified Installer
set -e

IP=$(curl -s ifconfig.me)
echo "════════════════════════════════════════════════════════════════"
echo "  🌊 ATLANTIS QUANTUM FORCE - UNIFIED INSTALLER"
echo "════════════════════════════════════════════════════════════════"

# 1. نصب پنل X-UI
echo "[1/4] 📦 نصب پنل X-UI..."
wget -q -O install.sh https://raw.githubusercontent.com/alireza0/x-ui/master/install.sh
bash install.sh <<< "y" > /dev/null 2>&1
x-ui setting -port 54321 -username admin -password Atlantis@2026 -webBasePath /atlantis
systemctl restart x-ui
echo "   ✅ پنل X-UI نصب شد"

# 2. نصب Nginx و SSL
echo "[2/4] 🔐 نصب Nginx و SSL..."
apt install nginx -y > /dev/null 2>&1
mkdir -p /etc/nginx/ssl
openssl req -x509 -nodes -newkey rsa:2048 \
  -keyout /etc/nginx/ssl/atlantis.key \
  -out /etc/nginx/ssl/atlantis.crt \
  -days 3650 \
  -subj "/C=US/ST=Atlantis/L=Ocean/O=Atlantis/CN=$IP" > /dev/null 2>&1
echo "   ✅ SSL Certificate created"

# 3. تنظیم Nginx
cat > /etc/nginx/sites-available/atlantis << EON
server {
    listen 443 ssl http2;
    server_name $IP;
    ssl_certificate /etc/nginx/ssl/atlantis.crt;
    ssl_certificate_key /etc/nginx/ssl/atlantis.key;
    location /atlantis/ {
        proxy_pass http://127.0.0.1:54321/atlantis/;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
server {
    listen 80;
    server_name $IP;
    return 301 https://\$host\$request_uri;
}
EON

ln -sf /etc/nginx/sites-available/atlantis /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
nginx -t && systemctl restart nginx
echo "   ✅ Nginx با SSL فعال شد"

# 4. داشبورد اطلسیس
echo "[3/4] 🌐 نصب داشبورد یکپارچه..."
mkdir -p /usr/local/x-ui/www
cat > /usr/local/x-ui/www/index.html << EON2
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head><meta charset="UTF-8"><title>🌊 اطلسیس</title>
<style>body{background:#0a192f;color:#64ffda;font-family:Tahoma;text-align:center;padding:50px;}
.card{background:#172a45;border-radius:20px;padding:40px;max-width:800px;margin:0 auto;}
.btn{background:#64ffda;color:#0a192f;padding:12px 30px;border-radius:30px;text-decoration:none;}</style>
</head>
<body><div class="card">
<h1>🌊 اطلسیس - Atlantis-XUI</h1>
<p style="color:#fff;margin:30px 0;">✅ نصب با موفقیت انجام شد!</p>
<a href="https://$IP/atlantis" class="btn">🚀 ورود به پنل مدیریت</a>
<p style="margin-top:30px;color:#8892b0;">👤 admin | 🔑 Atlantis@2026</p>
</div></body></html>
EON2
cd /usr/local/x-ui/www
nohup python3 -m http.server 54322 > /dev/null 2>&1 &
ufw allow 54322/tcp > /dev/null 2>&1
echo "   ✅ داشبورد فعال شد"

# 5. سیستم خودترمیم
echo "[4/4] 🩺 نصب سیستم خودترمیم..."
mkdir -p /usr/local/x-ui/scripts
cat > /usr/local/x-ui/scripts/healer.sh << 'EON3'
#!/bin/bash
systemctl is-active xray-v2ray.service || systemctl restart xray-v2ray.service
systemctl is-active x-ui || systemctl restart x-ui
systemctl is-active nginx || systemctl restart nginx
EON3
chmod +x /usr/local/x-ui/scripts/healer.sh
echo "*/5 * * * * /usr/local/x-ui/scripts/healer.sh >/dev/null 2>&1" | crontab -
echo "   ✅ سیستم خودترمیم فعال شد"

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "  ✅ نصب با موفقیت کامل شد!"
echo "  🌐 پنل مدیریت: https://$IP/atlantis"
echo "  👤 admin | 🔑 Atlantis@2026"
echo "  🌐 داشبورد: http://$IP:54322"
echo "════════════════════════════════════════════════════════════════"
