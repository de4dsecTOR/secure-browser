FROM debian:bookworm

ENV DEBIAN_FRONTEND=noninteractive

ARG USERNAME=browser
ARG UID=1000
ARG GID=1000

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        firefox-esr \
        xauth \
        dbus-x11 \
        libgtk-3-0 \
        libdbus-glib-1-2 \
        libasound2 \
        libnss3 \
        libgbm1 \
        fonts-dejavu \
        ca-certificates \
        tini && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Create a group only if it doesn't already exist
RUN if ! getent group ${GID} >/dev/null; then \
        groupadd -g ${GID} ${USERNAME}; \
    else \
        EXISTING_GROUP=$(getent group ${GID} | cut -d: -f1); \
        usermod -aG ${EXISTING_GROUP} root; \
    fi

# Create the user
RUN useradd \
    --uid ${UID} \
    --gid ${GID} \
    --create-home \
    --shell /bin/bash \
    ${USERNAME}

COPY docker/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

USER ${USERNAME}

WORKDIR /home/${USERNAME}

COPY config /config

ENTRYPOINT ["/usr/bin/tini","--","/entrypoint.sh"]
