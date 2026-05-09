FROM ubuntu:24.04

# Install packages
RUN apt-get update && apt-get install -y \
    xfce4 \
    x11vnc \
    xvfb \
    supervisor \
    xfce4-terminal \
    thunar \
    mousepad \
    novnc \
    websockify \
    xauth \
    && rm -rf /var/lib/apt/lists/*

# Copy startup scripts
COPY start-vnc.sh /start-vnc.sh
RUN chmod +x /start-vnc.sh
COPY supervisord.conf /etc/supervisord.conf

# Expose port for web access
EXPOSE 6080

# Create a user for VNC
RUN useradd -m user && echo "user:password" | chpasswd

# Set vnc.html as the default page
RUN cp /usr/share/novnc/vnc.html /usr/share/novnc/index.html

# Start supervisor to manage processes
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]