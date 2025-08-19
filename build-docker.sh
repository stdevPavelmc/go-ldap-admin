#!/bin/bash
set -e

# Build the Docker image
echo "Building go-ldap-admin Docker image..."
docker build -t go-ldap-admin:latest .

echo "Image built successfully!"
echo "You can now run the container with:"
echo "docker-compose up -d"
echo ""
echo "Or manually with:"
echo "docker run -d --name go-ldap-admin -p 8888:8888 -v \$(pwd)/data:/app/data go-ldap-admin:latest"

