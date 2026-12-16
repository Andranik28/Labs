# Bash Security Toolkit

A collection of three command-line Bash utilities for password generation, file encryption, and file integrity verification.

---

## 1. Strong Password Generator

A Bash script that generates secure, high-entropy passwords containing uppercase letters, lowercase letters, numbers, and special symbols.

### How to Run

**Generate a default 16-character password:**
```bash
./passgen.sh
```

**Generate a custom-length password (e.g., 24 characters):**
```bash
./passgen.sh 24
```

---

## 2. File Encryption & Decryption Tool

A Bash script that securely encrypts and decrypts files using OpenSSL (`AES-256-CBC` with PBKDF2 and salting).

### How to Run

**Encrypt a file:**
```bash
./crypt.sh encrypt <filename>
```

**Decrypt a file:**
```bash
./crypt.sh decrypt <filename>.enc
```

---

## 3. File Integrity & Hash Verifier

A Bash script that generates and verifies `SHA-256` checksums to detect unauthorized file modifications or corruption.

### How to Run

**Generate a checksum:**
```bash
./hashcheck.sh generate <filename>
```

**Verify file integrity:**
```bash
./hashcheck.sh verify <filename>
```
