# Specify Playwright MCP as base image
FROM mcr.microsoft.com/playwright/mcp:latest


# Set default environment variables
ENV PLAYWRIGHT_VIEWPORT_SIZE=1024,720

# Switch to root user for package installation
USER root

# Install required packages
RUN apt-get update && apt-get install -y  \
    xvfb \
    fluxbox \
    xterm \
    git \
    websockify \
    ca-certificates \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Create directory for X server and set permissions
RUN mkdir -p /tmp/.X11-unix && \
    chmod 1777 /tmp/.X11-unix

# Copy wrapper and startup scripts into container
COPY --chown=node:node chrome-wrapper.sh /usr/local/bin/chrome-wrapper.sh
COPY --chown=node:node startup.sh /usr/local/bin/startup.sh
RUN chmod +x /usr/local/bin/chrome-wrapper.sh /usr/local/bin/startup.sh

# Switch back to default user
USER node

# Expose ports
EXPOSE 8831

# Command to execute when container starts
ENTRYPOINT ["/usr/local/bin/startup.sh"]
