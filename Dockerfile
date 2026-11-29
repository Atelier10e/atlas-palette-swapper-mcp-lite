# Minimal image so MCP directories (e.g. Glama) can start and inspect the server.
# The server talks MCP over stdio, has no dependencies and needs no network.
FROM node:22-alpine
WORKDIR /app
COPY palette-swapper-mcp-lite.mjs ./
COPY example ./example
ENTRYPOINT ["node", "/app/palette-swapper-mcp-lite.mjs"]
