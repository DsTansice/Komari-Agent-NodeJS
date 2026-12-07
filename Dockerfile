FROM node:20-bookworm-slim

ENV NODE_ENV=production \
    KOMARI_DISABLE_REMOTE_CONTROL=true \
    KOMARI_AGENT_SCRIPT=index.js

WORKDIR /app

RUN apt-get update \
    && apt-get install -y --no-install-recommends iputils-ping \
    && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund

COPY --chown=node:node index.js index-v2.js ./

USER node

CMD ["sh", "-c", "exec node \"$KOMARI_AGENT_SCRIPT\""]
