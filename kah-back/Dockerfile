FROM node:22-bookworm-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssl python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
RUN npm ci

COPY prisma ./prisma
COPY prisma.config.ts tsconfig.json ./
COPY src ./src

# Generate Prisma Client (needs a dummy file: URL at build time)
RUN DATABASE_URL="file:/tmp/build.db" npm run db:generate && rm -f /tmp/build.db
RUN npm run build

EXPOSE 4100

CMD ["sh", "-c", "npx prisma db push && npx prisma db seed && node dist/server.js"]
