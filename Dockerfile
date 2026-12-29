FROM node:22-alpine
LABEL org.opencontainers.image.source="https://github.com/kim40404/remake-anything"
LABEL org.opencontainers.image.license="MIT"
LABEL io.modelcontextprotocol.server.name="io.github.kim40404/remake-anything"
RUN apk add --no-cache ffmpeg python3
WORKDIR /app
COPY . .
RUN npm ci && npm run build && npm prune --omit=dev
USER node
ENTRYPOINT ["node", "bin/remake-anything.js", "mcp"]
