# Stage 1: Build React application
FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

# Stage 2: Production image
FROM nginxinc/nginx-unprivileged:stable-alpine

COPY --from=build /app/build/ /usr/share/nginx/html/

EXPOSE 8080
