# Shadowsocks (Python) - GEMINI Context

This directory contains the Python implementation of Shadowsocks, a high-performance cross-platform secured SOCKS5 proxy.

## Project Overview

- **Purpose:** A fast tunnel proxy that helps bypass firewalls by encrypting traffic.
- **Core Technologies:** Python (2.6+ and 3.3+), socket programming (TCP/UDP), and various cryptographic libraries (OpenSSL, mbedTLS, libsodium).
- **Architecture:**
    - `shadowsocks/server.py`: The entry point for the Shadowsocks server (`ssserver`).
    - `shadowsocks/local.py`: The entry point for the Shadowsocks local client (`sslocal`).
    - `shadowsocks/eventloop.py`: A custom event loop implementation for handling asynchronous I/O.
    - `shadowsocks/tcprelay.py` & `shadowsocks/udprelay.py`: Core logic for relaying TCP and UDP traffic.
    - `shadowsocks/crypto/`: Pluggable encryption backend supporting various ciphers (AES, ChaCha20, Salsa20, etc.).

## Building and Running

### Installation
The project uses `setuptools`. To install in development mode:
```bash
pip install -e .
```

### Running the Proxy
- **Server:**
  ```bash
  ssserver -c config.json
  ```
- **Local Client:**
  ```bash
  sslocal -c config.json
  ```
- **Direct Arguments:**
  ```bash
  ssserver -p 443 -k password -m aes-256-gcm
  ```

### Configuration
A sample configuration is available in `config.json.example`. Key fields include `server`, `server_port`, `local_port`, `password`, and `method`.

## Development Conventions

### Coding Style
- Follows PEP 8 (checked via `pep8` and `pyflakes` in CI).
- Compatible with both Python 2 and Python 3.
- Uses `from __future__` imports for compatibility.

### Testing
The project has an extensive test suite located in `tests/`.
- **Integration Tests:** `python tests/test.py -c tests/aes.json` runs a full end-to-end test using a specific cipher configuration.
- **Unit/Plugin Tests:** Uses `nose` (e.g., `coverage run tests/nose_plugin.py`).
- **Standard CI Script:** `tests/jenkins.sh` runs the full suite including linting and various cipher configurations.
- **Cleanup:** Tests often create a `tmp/` directory which should be ignored or cleaned up.

### Key Files
- `setup.py`: Defines the package and console scripts (`sslocal`, `ssserver`).
- `shadowsocks/shell.py`: Handles command-line argument parsing and configuration loading.
- `shadowsocks/daemon.py`: Logic for running the server/client as a background daemon.
- `Dockerfile`: Provides a containerized environment for running Shadowsocks.
