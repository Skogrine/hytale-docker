# Hytale Server Docker Image

![GHCR Package](https://img.shields.io/badge/ghcr.io-hytale--server-blue)
![Image Size](https://img.shields.io/docker/image-size/temporalhq/hytale-server/latest)
![Docker Stars](https://img.shields.io/docker/stars/temporalhq/hytale-server)
![Docker Pull](https://img.shields.io/docker/pulls/temporalhq/hytale-server)

Unofficial Docker image for hosting a **Hytale Server**, featuring:
- Automated OAuth authentication
- Environment-driven configuration
- Simple deployment with Docker / Docker Compose

Published on **GitHub Container Registry (GHCR)**:  
`ghcr.io/skogrine/hytale-server:latest`

Or on Docker Registry:
`temporalhq/hytale-server:latest`

---

## 🚀 Quick Start

### Prerequisites

- Docker and Docker Compose installed
- `HytaleServer.jar` (Hytale server binary)
- `Assets.zip` (official Hytale assets)
- A Hytale account (OAuth authentication)

---

## 🧱 Directory Structure

```bash
mkdir -p hytale-server/{universe,logs,mods}
cd hytale-server
```

Place the following files in this directory:
- `HytaleServer.jar`
- `Assets.zip`

---

## 🐳 docker-compose.yml

```yaml
version: '3.8'

services:
  hytale-server:
    image: ghcr.io/skogrine/hytale-server:latest
    container_name: hytale-server
    restart: unless-stopped

    ports:
      - "5555:5555"

    environment:
      SERVER_NAME: "My Hytale Server"
      MOTD: "Welcome to my server!"
      MAX_PLAYERS: 100
      MAX_VIEW_RADIUS: 32
      DEFAULT_WORLD: default
      DEFAULT_GAMEMODE: Adventure
      JAVA_XMS: 2G
      JAVA_XMX: 4G
      # HYTALE_AUTO_AUTH: "true"   # recommended on first launch

    volumes:
      - ./HytaleServer.jar:/opt/hytale/HytaleServer.jar:ro
      - ./Assets.zip:/opt/hytale/Assets.zip:ro
      - ./universe:/opt/hytale/universe
      - ./logs:/opt/hytale/logs
      - ./mods:/opt/hytale/mods
      - ./config.json:/opt/hytale/config.json
      - ./auth.enc:/opt/hytale/auth.enc

    stdin_open: true
    tty: true
```

---

## 🔐 OAuth Authentication

### First-Time Authentication

```bash
docker-compose run --rm hytale-server auth
```

The container will display:
- An OAuth verification URL
- A code to enter on the website

Credentials are encrypted and stored in `auth.enc`.

### Re-authentication

```bash
rm -f auth.enc
docker-compose run --rm hytale-server auth
docker-compose restart
```

---

## 📝 Environment Variables

| Variable | Description | Default |
|--------|------------|---------|
| `SERVER_NAME` | Server name | `Hytale Server` |
| `MOTD` | Message of the day | empty |
| `PASSWORD` | Server password | empty |
| `MAX_PLAYERS` | Maximum players | `100` |
| `MAX_VIEW_RADIUS` | View distance | `32` |
| `DEFAULT_WORLD` | Default world | `default` |
| `DEFAULT_GAMEMODE` | Default game mode | `Adventure` |
| `JAVA_XMS` | Minimum Java memory | `1G` |
| `JAVA_XMX` | Maximum Java memory | `2G` |
| `HYTALE_PORT` | Server port | `5555` |

---

## 📁 Volume Mounts

| Path | Description |
|----|------------|
| `/opt/hytale/HytaleServer.jar` | Server executable |
| `/opt/hytale/Assets.zip` | Game assets |
| `/opt/hytale/universe` | World data |
| `/opt/hytale/logs` | Logs |
| `/opt/hytale/mods` | Mods |
| `/opt/hytale/config.json` | Server configuration |
| `/opt/hytale/auth.enc` | Encrypted OAuth credentials |

---

## 🛠️ Common Commands

```bash
docker-compose up -d
docker-compose logs -f
docker-compose restart
docker-compose down
docker exec -it hytale-server bash
```

---

## 🎮 Connecting to the Server

- **Address:** Host machine IP
- **Port:** `5555` (or your configured port)

---

## 💾 Backups

```bash
tar -czf backup-universe-$(date +%Y%m%d).tar.gz universe/
tar -czf backup-config-$(date +%Y%m%d).tar.gz \
  config.json auth.enc bans.json permissions.json whitelist.json
```

---

## 📊 Resource Requirements

**Minimum**
- 2 GB RAM
- 2 CPU cores

**Recommended**
- 4–8 GB RAM
- 4+ CPU cores

---

## 🔒 Security Notes

- Never share or commit `auth.enc`
- Use a strong `PASSWORD` for public servers
- Enable a whitelist for private servers
- Keep the image up to date via GHCR

---

## 📜 License & Disclaimer

This Docker image is provided **as-is** for the Hytale community.  
You are responsible for complying with **Hytale’s Terms of Service**.

This is an **unofficial image**, not affiliated with or endorsed by Hypixel Studios or Hytale.

---

**Published on GitHub Container Registry –  
Designed for clean, reproducible, and production-ready Hytale server deployments.**
