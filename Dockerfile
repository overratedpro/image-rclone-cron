FROM alpine:3.25.1

RUN \
    apk add --update --no-cache \
        rclone

ENTRYPOINT ["crond", "-f"]
