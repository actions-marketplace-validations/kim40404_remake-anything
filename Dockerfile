FROM node:22-alpine
RUN apk add --no-cache ffmpeg python3
WORKDIR /app
COPY . .
RUN npm ci && npm run build && npm prune --omit=dev
USER node
ENTRYPOINT ["node", "bin/remake-anything.js", "mcp"]
