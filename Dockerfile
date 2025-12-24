# Use the official n.eko firefox image
FROM m1k1o/neko:firefox

# Hugging Face runs as user 1000 by default
USER root

# Create necessary directories and set permissions for Hugging Face environment
RUN mkdir -p /tmp/.X11-unix && chmod 1777 /tmp/.X11-unix

# Switch to a non-root user (Hugging Face requirement)
USER 1000

# --- V3 CONFIGURATION (Latest) ---
# Bind to port 7860 for Hugging Face
ENV NEKO_SERVER_BIND=:7860

# Authentication (Change these!)
ENV NEKO_MEMBER_PROVIDER=multiuser
ENV NEKO_MEMBER_MULTIUSER_USER_PASSWORD=user123
ENV NEKO_MEMBER_MULTIUSER_ADMIN_PASSWORD=admin123

# Video & Network Settings
ENV NEKO_DESKTOP_SCREEN=1280x720@30
ENV NEKO_WEBRTC_ICELITE=true
ENV NEKO_WEBRTC_EPR=7860-7860
ENV NEKO_CAPTURE_VIDEO_CODEC=vp8

# Mandatory for Hugging Face
EXPOSE 7860