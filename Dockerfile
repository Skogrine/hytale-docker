FROM eclipse-temurin:21.0.5_11-jre-jammy

LABEL maintener="TemporalHQ"
LABEL description="Hytale server with OAuth authentication support"
LABEL org.opencontainers.image.source="https://github.com/Skogrine/hytale-docker"
LABEL org.opencontainers.image.version="1.0.0"

ENV HYTALE_PORT=5555 \
    SERVER_NAME="Hytale Server" \
    MOTD="" \
    MAX_PLAYERS=100 \
    MAX_VIEW_RADIUS=32 \
    DEFAULT_WORLD="default" \
    DEFAULT_GAMEMODE="Adventure" \
    JAVA_XMS=1G \
    JAVA_XMX=2G

RUN apt-get update && \
    apt-get install -y wget curl jq unzip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt/hytale
RUN mkdir -p logs mods universe

COPY Assets.zip /Assets.zip
COPY HytaleServer.jar HytaleServer.jar
COPY entrypoint.sh /entrypoint.sh
COPY configure.sh /configure.sh
RUN chmod +x /entrypoint.sh /configure.sh

EXPOSE ${HYTALE_PORT}

VOLUME ["/opt/hytale/universe", "/opt/hytale/logs", "/opt/hytale/mods"]

ENTRYPOINT ["/entrypoint.sh"]
CMD ["start"]