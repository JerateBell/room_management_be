# --- STAGE 1: Build ---
FROM node:20 AS builder
WORKDIR /app

COPY package*.json ./
RUN npm i -g @nestjs/cli
RUN npm install
COPY . .
RUN npm run build
RUN ls -la /app/dist && [ -f /app/dist/main.js ] || (echo "Error: main.js not found in /app/dist" && exit 1)

# --- STAGE 2: Run ---
FROM node:20
WORKDIR /app

COPY --from=builder /app/dist ./dist
COPY package*.json ./
RUN npm install --omit=dev

EXPOSE 3000
CMD ["npm", "run", "start:prod"]