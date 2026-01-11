# Use a base image with Python and basic tools
FROM ubuntu:22.04

# Set environment variables to prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive
ENV VNC_PW=password
ENV RESOLUTION=1280x720

# Update package lists and install all necessary software in one go
# tigervnc-standalone-server: The VNC server
# xfce4, xfce4-goodies: The lightweight desktop environment
# firefox: The web browser
# novnc, websockify: The web-based VNC client and its WebSocket proxy
RUN apt-get update && \
    apt-get install -y \
    tigervnc-standalone-server \
    xfce4 \
    xfce4-goodies \
    firefox \
    novnc \
    websockify \
    && rm -rf /var/lib/apt/lists/*

# Create a startup script
COPY run.sh /run.sh
RUN chmod +x /run.sh

# Expose the port that noVNC will listen on
EXPOSE 7860

# Set the command to run our startup script
CMD ["/run.sh"]