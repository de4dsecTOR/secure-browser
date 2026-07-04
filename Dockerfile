FROM debian:bookworm

ENV DEBIAN_FRONTEND=noninteractive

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

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/usr/bin/tini","--","/entrypoint.sh"]
