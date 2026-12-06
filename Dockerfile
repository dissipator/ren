FROM node:22-alpine AS core
RUN apk add --no-cache curl unzip
WORKDIR /dl
RUN curl -fsSL -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
 && unzip -q xray.zip xray \
 && chmod +x xray

FROM node:22-alpine
WORKDIR /app
COPY package.json index.js ./
COPY --from=core /dl/xray /app/xray
ENV XRAY_BIN=/app/xray
EXPOSE 3000
CMD ["node", "index.js"]
