# frontend/Dockerfile (Option A)
FROM node:18-alpine AS build
WORKDIR /app

# install dependencies
COPY package*.json ./
RUN npm ci

# copy source
COPY . .

# build Angular 15 to /app/dist (no project-name folder)
RUN npm run build -- --configuration production --output-path=dist

# runtime stage
FROM nginx:stable-alpine
# Remove default nginx static files
RUN rm -rf /usr/share/nginx/html/*
# copy build output (now at /app/dist/)
COPY --from=build /app/dist/ /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
