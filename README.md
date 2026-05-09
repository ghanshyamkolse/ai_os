# ai_os

A lightweight, containerized desktop operating system based on Ubuntu Linux with XFCE desktop environment, accessible via web browser using noVNC.

## Overview

This project creates a full desktop OS inside a Docker container. It includes:

- Ubuntu Linux base
- XFCE desktop environment
- x11vnc for remote desktop
- noVNC for web-based access
- Basic applications: Terminal, File Manager, Text Editor

The container runs a complete desktop that you can access from any browser without needing local VNC clients.

## Prerequisites

- Docker installed and running (Docker Desktop on Windows/Mac)
- At least 2GB free RAM for smooth operation
- Web browser (Chrome, Firefox, etc.)

## Quick Start

1. **Clone or download this repository**

2. **Build the Docker image:**

   ```bash
   docker build -t ai_os .
   ```

   This may take 5-10 minutes on first run as it downloads and installs packages.

3. **Run the container:**

   ```bash
   docker run -p 6080:6080 ai_os
   ```

   The container will start and display logs. Wait for it to stabilize (about 10-20 seconds).

4. **Access the desktop:**
   Open your web browser and go to: `http://localhost:6080`
   - Username: `user`
   - Password: `password`
   - VNC Password: `password`

## Detailed Instructions

### Building the Image

The Dockerfile installs:

- XFCE4 desktop
- TigerVNC server
- noVNC web client
- Supervisor for process management
- Basic XFCE apps (terminal, thunar, mousepad)

Build time: ~5-10 minutes
Image size: ~855MB (optimized)

### Running the Container

- **Port mapping:** 6080 (web access)
- **User:** `user` with password `password`
- **VNC password:** `password` (set in start-vnc.sh)

The container starts:

1. VNC server on display :1
2. XFCE desktop session
3. noVNC web server on port 6080

### Accessing the GUI

1. Start the container as above
2. Open `http://localhost:6080` in browser
3. Click "Connect" (no authentication required in browser)
4. The XFCE desktop should load

### Customization

#### Changing Passwords

Edit `start-vnc.sh`:

```bash
echo "newpassword" | vncpasswd -f > ~/.vnc/passwd
```

And Dockerfile for user password:

```bash
RUN echo "user:newpassword" | chpasswd
```

#### Adding Applications

Edit Dockerfile to install more packages:

```dockerfile
RUN apk add --no-cache firefox libreoffice
```

#### Changing Resolution

Edit `start-vnc.sh`:

```bash
vncserver :1 -geometry 1920x1080 -depth 24
```

#### Persistent Storage

Run with volume mount:

```bash
docker run -p 6080:6080 -v /host/path:/home/user/data ai_os
```

## Troubleshooting

### Container Won't Start

- Check Docker is running
- Ensure port 6080 is free
- View logs: `docker logs <container_id>`

### Can't Access Web Interface

- Verify container is running: `docker ps`
- Check port mapping
- Try different browser or incognito mode

### Desktop Not Loading

- Wait longer (up to 30 seconds for first start)
- Check VNC logs in container output
- Ensure sufficient RAM

### VNC Connection Failed

- Password is "password" (case-sensitive)
- Check supervisord logs

### Build Fails

- Clear Docker cache: `docker system prune`
- Check internet connection for package downloads
- Ensure sufficient disk space

## Architecture

- **Base:** Alpine Linux (minimal, secure)
- **Desktop:** XFCE4 (lightweight, fast)
- **Remote Access:** TigerVNC + noVNC
- **Process Management:** Supervisor
- **User:** Non-root user for security

## Security Notes

- Default passwords should be changed for production use
- Container runs with limited privileges
- No external network access by default
- Consider firewall rules for port 6080

## Development

To modify:

1. Edit Dockerfile, start-vnc.sh, supervisord.conf
2. Rebuild: `docker build -t ai_os .`
3. Test: `docker run -p 6080:6080 ai_os`

## License

This project uses open-source components:

- Alpine Linux
- XFCE
- TigerVNC
- noVNC

## Support

If issues persist:

1. Check Docker and container logs
2. Verify system requirements
3. Try rebuilding from scratch

Enjoy your containerized desktop OS!
