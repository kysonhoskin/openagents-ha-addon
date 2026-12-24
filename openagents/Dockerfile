ARG BUILD_FROM=ghcr.io/home-assistant/amd64-base:3.21
FROM ${BUILD_FROM}

# Install dependencies
RUN apk add --no-cache \
    nodejs \
    npm \
    bash \
    curl \
    git \
    openssh-client \
    python3 \
    py3-pip \
    build-base \
    && npm install -g @openagents-org/agent-launcher \
    && npm install -g ttyd \
    && mkdir -p /data /root/.openagents

# Copy run script
COPY run.sh /
RUN chmod a+x /run.sh

# Labels
LABEL \
    io.hass.name="OpenAgents Launcher" \
    io.hass.description="Run OpenAgents agents 24/7 on Home Assistant" \
    io.hass.arch="${BUILD_ARCH}" \
    io.hass.type="addon" \
    io.hass.version="${BUILD_VERSION}" \
    maintainer="kysonhoskin" \
    org.opencontainers.image.title="OpenAgents Launcher" \
    org.opencontainers.image.description="Home Assistant add-on for OpenAgents agent launcher" \
    org.opencontainers.image.source="https://github.com/kysonhoskin/openagents-ha-addon" \
    org.opencontainers.image.licenses="Apache-2.0"

CMD [ "/run.sh" ]
