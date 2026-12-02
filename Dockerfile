
FROM node:20-alpine

# Update Alpine OS packages to patched versions
RUN apk upgrade --no-cache

ENV NODE_ENV=production
ENV PORT=3000
ENV HOST=0.0.0.0

WORKDIR /app

COPY package*.json ./

# Install application dependencies, then remove npm CLI
RUN npm ci --omit=dev \
    && npm cache clean --force \
    && rm -rf /usr/local/lib/node_modules/npm \
              /usr/local/bin/npm \
              /usr/local/bin/npx

COPY --chown=node:node src ./src
COPY --chown=node:node public ./public

USER node

EXPOSE 3000

# Run Node.js directly; npm is not needed at runtime
CMD ["node", "src/index.js"]

