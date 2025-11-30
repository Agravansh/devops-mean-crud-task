# frontend/Dockerfile

# ---- build stage ----
FROM node:18-alpine AS build
WORKDIR /app

# copy package files and install
COPY package*.json ./
RUN npm ci

# copy source and build
COPY . .
# build in production mode; adjust base-href if required
RUN npm run build -- --output-path=dist --prod

# ---- runtime stage ----
FROM nginx:stable-alpine
# Remove default nginx static files
RUN rm -rf /usr/share/nginx/html/*
# Copy built angular files to nginx html dir
COPY --from=build /app/dist/ /usr/share/nginx/html/

# Optional: copy custom nginx config (if you need SPA routing)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
