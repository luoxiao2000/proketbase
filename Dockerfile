# Stage 1: Download the PocketBase binary
FROM alpine:latest AS downloader

# You can update this version number as new releases come out
ARG PB_VERSION=0.35.0
RUN apk add --no-cache ca-certificates unzip wget

# Download for Linux AMD64 (Standard for Docker Hub images)
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
    && unzip pocketbase_${PB_VERSION}_linux_amd64.zip -d /pb

# Stage 2: Final lightweight image
FROM alpine:latest
RUN apk add --no-cache ca-certificates

# Copy the binary from the downloader stage
COPY --from=downloader /pb/pocketbase /usr/local/bin/pocketbase

# Expose PocketBase's default port
EXPOSE 8090

# Start PocketBase and bind to 0.0.0.0 so it's reachable outside the container
CMD ["pocketbase", "serve", "--http=0.0.0.0:8090"]