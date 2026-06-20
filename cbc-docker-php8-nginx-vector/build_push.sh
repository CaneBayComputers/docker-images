#!/bin/bash

# Install Docker CLI if not present
if ! command -v docker &> /dev/null; then
    echo "Docker not found, installing Docker CLI..."
    curl -fsSL https://get.docker.com -o get-docker.sh
    sh get-docker.sh || { echo "Docker installation failed"; exit 1; }
    rm get-docker.sh
fi

# Variables
DOCKER_HUB_TAG="canebaycomputers/cbc:nginx-php8-vector"

# Log in to Docker Hub
echo "Logging in to Docker Hub..."
sudo docker login || { echo "Docker login failed"; exit 1; }

# Build the Docker image in the current directory
echo "Building the Docker image..."
sudo docker build -t local-image-vector . || { echo "Docker build failed"; exit 1; }

# Tag the image
echo "Tagging image as $DOCKER_HUB_TAG..."
sudo docker tag local-image-vector "$DOCKER_HUB_TAG" || { echo "Tagging failed"; exit 1; }

# Push the image
echo "Pushing image to Docker Hub..."
sudo docker push "$DOCKER_HUB_TAG" || { echo "Push failed"; exit 1; }

echo "Image built, tagged, and pushed successfully!"
