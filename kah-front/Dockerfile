FROM node:22-bookworm-slim

WORKDIR /app

ARG NEXT_PUBLIC_API_URL=https://quiz.ignis-0g.space
ARG NEXT_PUBLIC_SOCKET_URL=https://quiz.ignis-0g.space
ENV NEXT_PUBLIC_API_URL=${NEXT_PUBLIC_API_URL}
ENV NEXT_PUBLIC_SOCKET_URL=${NEXT_PUBLIC_SOCKET_URL}

COPY package.json package-lock.json ./
RUN npm ci

COPY next.config.ts tsconfig.json postcss.config.mjs next-env.d.ts ./
COPY src ./src

RUN npm run build

EXPOSE 3100

CMD ["npx", "next", "start", "-p", "3100", "-H", "0.0.0.0"]
