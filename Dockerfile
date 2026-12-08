FROM node:26-bookworm AS builder

RUN npm install -g pnpm@12.16.1

WORKDIR /app

COPY package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile

COPY . .

RUN pnpm build

FROM node:26-bookworm

WORKDIR /app

RUN npm install -g pnpm@12.16.1

COPY --from=builder /app /app

ENV PORT=8080

CMD ["pnpm", "start"]
