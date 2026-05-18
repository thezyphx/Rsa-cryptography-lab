#!/bin/bash
# RSA Cryptography Lab — thezyphx

echo "============================================"
echo " RSA CRYPTOGRAPHY LAB — thezyphx"
echo "============================================"

echo ""
echo "[1] Generating 2048-bit RSA keypair..."
openssl genrsa -out private.pem 2048
openssl rsa -in private.pem -pubout -out public.pem
openssl rsa -in private.pem -noout -check

echo ""
echo "[2] Encrypting a message with public key..."
echo "Signed: thezyphx" > msg.txt
openssl pkeyutl -encrypt -inkey public.pem -pubin -in msg.txt -out enc.bin
xxd enc.bin | head -4

echo ""
echo "[3] Decrypting with private key..."
openssl pkeyutl -decrypt -inkey private.pem -in enc.bin

echo ""
echo "[4] Generating weak 512-bit key for comparison..."
openssl genrsa -out weak.pem 512
openssl rsa -in weak.pem -text -noout | grep "modulus" -A 5

echo ""
echo "[5] Pulling live TLS cert from google.com..."
echo | openssl s_client -connect google.com:443 2>/dev/null \
  | openssl x509 -text -noout \
  | grep -A 8 "Public Key Algorithm"

echo ""
echo "============================================"
echo " LAB COMPLETE — See lab-notes.md for analysis"
echo "============================================"
