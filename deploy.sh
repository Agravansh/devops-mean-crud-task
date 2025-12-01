#!/bin/bash
set -e

# move to project dir where docker-compose.prod.yml is located
PROJECT_DIR="/home/ubuntu/app"   # change if you deploy elsewhere
cd "$PROJECT_DIR"

# pull latest images from Docker Hub
docker compose pull

# recreate containers with new images
docker compose up -d

# optional: prune unused images
docker image prune -f

echo "Deployment finished on $(hostname) at $(date)"
