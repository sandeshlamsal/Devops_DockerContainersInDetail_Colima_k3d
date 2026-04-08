# Docker Setup Guide

Install Docker on Windows, Linux (Ubuntu), and macOS, then verify with an Nginx pod.

---

## macOS

### Option A — Docker Desktop
```bash
brew install --cask docker
```
Open **Docker Desktop** from Applications and wait for it to start (whale icon in menu bar).

### Option B — Colima (no Docker Desktop)
```bash
brew install colima docker
colima start --cpu 2 --memory 4 --disk 20
```

### Verify
```bash
docker --version
docker info
```

---

## Linux (Ubuntu)

### 1. Remove old versions
```bash
sudo apt remove docker docker-engine docker.io containerd runc
```

### 2. Install dependencies
```bash
sudo apt update
sudo apt install -y ca-certificates curl gnupg lsb-release
```

### 3. Add Docker's official GPG key and repo
```bash
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

### 4. Install Docker Engine
```bash
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

### 5. Run Docker without sudo (optional)
```bash
sudo usermod -aG docker $USER
newgrp docker
```

### 6. Enable Docker on startup
```bash
sudo systemctl enable docker
sudo systemctl start docker
```

### Verify
```bash
docker --version
docker info
```

---

## Windows

### Prerequisites
- Windows 10 (64-bit, Build 19041+) or Windows 11
- WSL 2 enabled

### 1. Enable WSL 2
Open PowerShell as Administrator:
```powershell
wsl --install
wsl --set-default-version 2
```
Restart your machine.

### 2. Install Docker Desktop
Download and run the installer from:
```
https://docs.docker.com/desktop/install/windows-install/
```

During installation:
- Check **Use WSL 2 instead of Hyper-V**
- Check **Add shortcut to desktop**

### 3. Start Docker Desktop
Launch from Start menu. Wait for the whale icon in the system tray to turn steady.

### Verify (PowerShell or WSL terminal)
```powershell
docker --version
docker info
```

---

## Verify Setup with Nginx Pod

Run the same verification steps on all platforms.

### 1. Run an Nginx container
```bash
docker run -d --name nginx-test -p 8080:80 nginx:alpine
```

### 2. Check it's running
```bash
docker ps
```

Expected output:
```
CONTAINER ID   IMAGE          COMMAND                  STATUS         PORTS
abc123         nginx:alpine   "/docker-entrypoint.…"   Up X seconds   0.0.0.0:8080->80/tcp
```

### 3. Test the response
```bash
curl http://localhost:8080
```

Expected output:
```html
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
...
```

### 4. Check logs
```bash
docker logs nginx-test
```

### 5. Cleanup
```bash
docker stop nginx-test
docker rm nginx-test
```

---

## Quick Reference

| Platform | Start Command | Stop Command |
|----------|--------------|--------------|
| macOS (Colima) | `colima start` | `colima stop` |
| macOS (Desktop) | Open Docker Desktop | Quit from menu bar |
| Ubuntu | `sudo systemctl start docker` | `sudo systemctl stop docker` |
| Windows | Open Docker Desktop | Quit from system tray |
