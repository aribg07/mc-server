
FROM eclipse-temurin:17-jre-jammy

# Install required system packages
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    unzip && \
    rm -rf /var/lib/apt/lists/*

# Install ngrok
RUN curl -fL \
    https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.zip \
    -o /tmp/ngrok.zip && \
    unzip /tmp/ngrok.zip -d /usr/local/bin && \
    chmod +x /usr/local/bin/ngrok && \
    rm /tmp/ngrok.zip

# Minecraft server directory
WORKDIR /data

# Persistent server data
VOLUME ["/data"]

# Minecraft port
EXPOSE 25565

# Copy startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/start.sh"]
