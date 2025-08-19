FROM ubuntu:24.04 AS builder

LABEL maintainer="pavelmc@gmail.com"

WORKDIR /app

# Install required packages
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    unzip \
    ca-certificates \
    golang \
    git \
    upx \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set Go environment variables
ENV GOPROXY=https://goproxy.io
ENV GO111MODULE=on
ENV CGO_ENABLED=0
ENV GOOS=linux

# Copy source code
COPY . .

# Download frontend UI
RUN release_url=$(curl -s https://api.github.com/repos/eryajf/go-ldap-admin-ui/releases/latest | grep "browser_download_url" | grep -v 'dist.zip.md5' | cut -d '"' -f 4) && \
    wget $release_url && \
    unzip dist.zip && \
    rm dist.zip && \
    mkdir -p public/static && \
    mv dist/* public/static/

# Download wait tool for container orchestration
RUN wget -O wait https://github.com/ufoscout/docker-compose-wait/releases/download/2.9.0/wait && \
    chmod +x wait

# Build the application
RUN go build -o go-ldap-admin . && \
    upx -9 go-ldap-admin

# Final stage
FROM ubuntu:24.04

LABEL maintainer="pavelmc@gmail.com"

WORKDIR /app

# Install minimal runtime dependencies
RUN apt-get update && apt-get install -y \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy built artifacts from builder stage
COPY --from=builder /app/wait /app/
COPY --from=builder /app/go-ldap-admin /app/
COPY --from=builder /app/public/static /app/public/static
COPY docker-entrypoint.sh /app/

# Create directories for data and logs
RUN mkdir -p /app/data/logs

# Set executable permissions
RUN chmod +x /app/wait /app/go-ldap-admin /app/docker-entrypoint.sh

# Expose the application port
EXPOSE 8888

# Set entrypoint
ENTRYPOINT ["/app/docker-entrypoint.sh"]

