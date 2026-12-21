
# Stage 1: Install dependencies and build the frontend
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --no-audit --no-fund \
    --maxsockets=1 \
    --fetch-retries=10 \
    --fetch-retry-mintimeout=20000 \
    --fetch-retry-maxtimeout=120000 \
    --fetch-timeout=600000

COPY . .

ENV NEXT_TELEMETRY_DISABLED=1

# Production frontend configuration
ARG NEXT_PUBLIC_API_URL=/api/v1
ARG NEXT_PUBLIC_USE_MOCKS=false
ARG NEXT_PUBLIC_ENABLE_NOTIFICATIONS=true

ENV NEXT_PUBLIC_API_URL=${NEXT_PUBLIC_API_URL}
ENV NEXT_PUBLIC_USE_MOCKS=${NEXT_PUBLIC_USE_MOCKS}
ENV NEXT_PUBLIC_ENABLE_NOTIFICATIONS=${NEXT_PUBLIC_ENABLE_NOTIFICATIONS}

# Make the API proxy available during the Next.js build
ARG API_PROXY_TARGET=http://backend:4000
ENV API_PROXY_TARGET=${API_PROXY_TARGET}

RUN npm run build


# Stage 2: Production image
FROM node:22-alpine AS runner

WORKDIR /app

ENV NODE_ENV=production
ENV NEXT_TELEMETRY_DISABLED=1
ENV PORT=3000
ENV HOSTNAME=0.0.0.0

COPY --from=builder /app/public ./public
COPY --from=builder /app/.next/standalone ./
COPY --from=builder /app/.next/static ./.next/static

EXPOSE 3000

CMD ["node", "server.js"]

