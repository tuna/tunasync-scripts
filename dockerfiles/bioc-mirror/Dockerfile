FROM scratch AS fetcher

ADD https://github.com/seandavi/bioc-infrastructure.git#main:packages/docs /fetcher/docs

FROM debian:trixie-slim
LABEL maintainer="Miao Wang <shankerwangmiao@gmail.com>"

RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates curl jq rclone && \
    rm -rf /var/lib/apt/lists/*

COPY --from=fetcher /fetcher/docs/mirror-sync.sh /usr/local/bin/mirror-sync.sh

CMD [ "/bin/bash" ]
