FROM docker.io/debian:13.8-slim as builder

ENV DPKG_FRONTEND=noninteractive

RUN \
    apt update -y \
    && apt install -y \
        build-essential  \
        git \
        golang-go

WORKDIR /src/rolesanywhere-credential-helper

RUN \
   git clone --depth=1 --branch='v1.8.7' \
        'https://github.com/aws/rolesanywhere-credential-helper.git' \
        /src/rolesanywhere-credential-helper \
    && make release


FROM docker.io/debian:13.8-slim

ENV DPKG_FRONTEND=noninteractive

RUN \
    apt update -y \
    && apt install -y \
        cron \
        rclone

COPY --from=builder /src/rolesanywhere-credential-helper/build/bin/aws_signing_helper /usr/bin/

ENTRYPOINT ["cron", "-f"]
