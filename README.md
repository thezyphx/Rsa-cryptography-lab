# RSA Cryptography Lab

Hands-on lab exploring RSA encryption from key generation
to real-world attack vectors — built entirely in Kali Linux.

## What I built
- Generated a 2048-bit RSA keypair and inspected the full modulus
- Encrypted and decrypted a message using my own keys
- Built a 512-bit weak key demo and compared to 2048-bit
- Pulled and parsed the live TLS cert from google.com

## What actually surprised me
I assumed RSA was hard to break because the math was complex.
The lab showed me the opposite — the math is solid.
What breaks is the implementation. Same plaintext always
produces same ciphertext in textbook RSA.
That alone makes it exploitable before you touch the key.

## Attack vectors researched
- ROCA (CVE-2017-15361) — weak prime generation, Infineon chips
- ROBOT (2017) — PKCS#1 v1.5 padding oracle, 19yr old vulnerability
- Common modulus attack — shared n, plaintext without private key

## Why weak.pem is in this repo
This is a deliberately generated 512-bit RSA key — included as a
demonstration artifact. 512-bit RSA was publicly cracked in 1999.
It exists here to show the visual difference in modulus size vs
a modern 2048-bit key, and to illustrate why key size matters.
It is not a key used for any real purpose.

## Run the lab yourself
    git clone https://github.com/thezyphx/rsa-cryptography-lab
    cd rsa-cryptography-lab
    chmod +x scripts/rsa_lab.sh
    ./scripts/rsa_lab.sh

Requires OpenSSL and an internet connection for the TLS cert step.

## Environment
- OS: Kali Linux
- Tool: OpenSSL

## Screenshots
All terminal outputs in /screenshots
