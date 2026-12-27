FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl unzip \
 && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip /tmp/xray.zip -d /usr/local/bin/ \
 && chmod +x /usr/local/bin/xray \
 && rm /tmp/xray.zip
COPY config.json /etc/xray/config.json
EXPOSE 10000
CMD ["sh","-c","sed -i \"s/10000/${PORT:-10000}/g\" /etc/xray/config.json && sed -i \"s/PLACEHOLDER/${UUID}/g\" /etc/xray/config.json && /usr/local/bin/xray run -c /etc/xray/config.json"]
