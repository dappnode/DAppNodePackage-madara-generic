ARG UPSTREAM_VERSION=latest
FROM ghcr.io/madara-alliance/madara:nightly

ARG NETWORK=mainnet

# Set working directory
WORKDIR /app

# Install additional dependencies for health checks and monitoring
RUN apt-get update && apt-get install -y \
    curl \
    jq \
    && rm -rf /var/lib/apt/lists/*

# Create data directory
RUN mkdir -p /data

# Copy entrypoint script
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

# Set environment variables
ENV NETWORK=${NETWORK}

# Create non-root user for security
RUN groupadd -r madara && useradd -r -g madara madara
RUN chown -R madara:madara /data

# Expose ports
# 9944: JSON-RPC API (configurable)
# 30333: P2P networking
EXPOSE 9944 30333

# Health check using RPC endpoint
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f -X POST \
    -H "Content-Type: application/json" \
    -d '{"jsonrpc":"2.0","method":"starknet_chainId","params":[],"id":1}' \
    http://localhost:${MADARA_RPC_PORT:-9944} || exit 1

# Switch to non-root user
USER madara

# Set entrypoint
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
