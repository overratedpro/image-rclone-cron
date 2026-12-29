FROM docker.io/debian:13.8-slim

ENV DPKG_FRONTEND=noninteractive

RUN \
    apt update -y \
    && apt install -y \
        cron \
        rclone

ENTRYPOINT ["cron", "-f"]
