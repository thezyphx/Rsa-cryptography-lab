# RSA Lab Notes — thezyphx

## What I Built
- Generated a 2048-bit RSA keypair and inspected the full modulus
- Encrypted a custom message using the public key and decrypted with private key
- Generated a deliberately weak 512-bit RSA key and compared modulus size
- Retrieved and parsed the live TLS certificate from google.com

## What Surprised Me Most
Before this lab, I thought RSA was difficult to break mainly because
the mathematics behind it was complex. What the lab showed me was the
opposite — the math is solid. What breaks is the implementation.
Textbook RSA always produces the same ciphertext for the same plaintext,
making it predictable and vulnerable before you even touch the key.

## Attack Vectors I Researched

### ROCA (CVE-2017-15361)
Weak prime generation in Infineon chips. Hit Estonian national ID cards
and YubiKeys. Keys factored in hours once the pattern was known.

### ROBOT (Return Of Bleichenbacher's Oracle Threat)
PKCS#1 v1.5 padding oracle. Bleichenbacher published this in 1998.
Major vendors including Cisco, F5, Citrix and Facebook were still
vulnerable 19 years later in 2017.

### Common Modulus Attack
If two RSA key pairs share the same modulus n, the Extended Euclidean
Algorithm recovers plaintext without ever accessing the private key.

## My Observation on the ROBOT Timeline
19 years between a published paper and production systems still vulnerable
tells you everything about how security debt works. The knowledge existed.
The patches did not ship. That gap is where real security engineering lives.

## Environment
- OS: Kali Linux
- Tool: OpenSSL
- Directory: ~/rsa_crypto_lab
