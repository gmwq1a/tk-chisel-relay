FROM alpine:3.20
ARG CHISEL_VERSION=1.10.1
RUN apk add --no-cache wget \
 && wget -qO- "https://github.com/jpillora/chisel/releases/download/v${CHISEL_VERSION}/chisel_${CHISEL_VERSION}_linux_amd64.gz" | gunzip > /usr/local/bin/chisel \
 && chmod +x /usr/local/bin/chisel
EXPOSE 10000
CMD chisel server --port "${PORT:-10000}" --auth "${CHISEL_AUTH}" --reverse --socks5
