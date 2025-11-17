# Stage 1: build (Node)
FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --silent
COPY . .
# Vite builds to `dist` by default
RUN npm run build

# Stage 2: serve with nginx
FROM nginx:stable-alpine
# Copy built files from /app/dist instead of /app/build
COPY --from=build /app/dist /usr/share/nginx/html
# Optional nginx config for SPA routing (if you have nginx.conf)
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
