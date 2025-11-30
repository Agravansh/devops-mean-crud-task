# backend/Dockerfile
# Use official Node image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies (package.json & lock)
COPY package*.json ./
RUN npm ci --only=production

# Copy source code
COPY . .

# Expose port your server listens on (match server.js)
ENV PORT=8080
EXPOSE 8080

# Set NODE_ENV
ENV NODE_ENV=production

# Start the app (adjust if you use npm start script)
CMD ["node", "server.js"]

