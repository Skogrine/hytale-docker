# syntax=docker/dockerfile:1.7

FROM eclipse-temurin:21.0.9_10-jre-jammy@sha256:cc11c035bb25cc709d7b1e3f43cbff15d69e06e2dba23eec431b64627d27e705

LABEL maintener="TemporalHQ"
LABEL description="Hytale server with OAuth authentication support"
LABEL org.opencontainers.image.source="https://github.com/Skogrine/hytale-docker"
LABEL org.opencontainers.image.version="1.2.0"

ENV HYTALE_PORT=5520 \
    SERVER_NAME="Hytale Server" \
    MOTD="" \
    MAX_PLAYERS=100 \
    MAX_VIEW_RADIUS=32 \
    DEFAULT_WORLD="default" \
    DEFAULT_GAMEMODE="Adventure" \
    JAVA_XMS=1G \
    JAVA_XMX=2G

RUN apt-get update && \
    apt-get install -y --no-install-recommends jq ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN groupadd -r hytale && \
    useradd -r -g hytale -u 10001 -d /opt/hytale -s /sbin/nologin hytale

WORKDIR /opt/hytale
RUN mkdir -p logs mods universe && \
    chown -R hytale:hytale /opt/hytale

COPY --chown=hytale:hytale entrypoint.sh /entrypoint.sh
COPY --chown=hytale:hytale configure.sh /configure.sh
RUN chmod 750 /entrypoint.sh /configure.sh

EXPOSE ${HYTALE_PORT}/udp

VOLUME ["/opt/hytale/universe", "/opt/hytale/logs", "/opt/hytale/mods"]

USER hytale

ENTRYPOINT ["/entrypoint.sh"]
CMD ["start"]
