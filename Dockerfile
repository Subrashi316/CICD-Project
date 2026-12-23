# Stage 1: Build React application
FROM nginxinc/nginx-unprivileged:stable-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

# Stage 2: Production image
FROM 1.30.9-alpine-slim

COPY --from=build /app/build/ /usr/share/nginx/html/

EXPOSE 8080
