#!/bin/bash
SSL_DIR="/usr/local/xray-core-plus/security/ssl"
mkdir -p $SSL_DIR
openssl req -x509 -nodes -newkey rsa:2048 \
    -keyout $SSL_DIR/key.pem \
    -out $SSL_DIR/cert.pem \
    -days 3650 \
    -subj "/C=US/ST=Quantum/L=Atlantis/O=XRAY-CORE/CN=94.182.92.22"
chmod 644 $SSL_DIR/cert.pem
chmod 600 $SSL_DIR/key.pem
echo "✅ SSL Certificate created"
