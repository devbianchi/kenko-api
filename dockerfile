# API Kenko (Node 24, conforme o .nvmrc)
FROM node:24-alpine

WORKDIR /app

# Dependências primeiro, para aproveitar o cache de camadas do Docker
COPY package.json package-lock.json ./
RUN npm ci

COPY tsconfig.json tsconfig.build.json ./
COPY src ./src
RUN npm run build

ENV NODE_ENV=development
ENV PORT=8080
EXPOSE 8080

CMD ["sh", "-c", "npm run db:migrate && if [ \"$SEED_ON_START\" = \"true\" ]; then npm run db:seed; fi && node dist/server.js"]
