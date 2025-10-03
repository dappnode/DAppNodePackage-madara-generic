#!/bin/bash

set -e

echo "🚀 Starting Madara Starknet Client"
echo "================================="

# Build CLI arguments just like the official Docker example
MADARA_ARGS=()

# Add node name
MADARA_ARGS+=("--name" "${NODE_NAME:-DappNode-Madara}")

# Add node mode (--full, --sequencer, or --devnet)
case "${NODE_MODE:-full}" in
    "full")
        MADARA_ARGS+=("--full")
        echo "🔍 Mode: Full node"
        ;;
    "sequencer")
        MADARA_ARGS+=("--sequencer")
        echo "⚡ Mode: Sequencer"
        ;;
    "devnet")
        MADARA_ARGS+=("--devnet")
        echo "🧪 Mode: Devnet"
        ;;
esac

# Add network
MADARA_ARGS+=("-n" "${NETWORK:-mainnet}")

# Add base path
MADARA_ARGS+=("--base-path" "${MADARA_BASE_PATH:-/data}")

# Add RPC port
MADARA_ARGS+=("--rpc-port" "${RPC_PORT:-9944}")

# Add RPC external if enabled
if [ "${RPC_EXTERNAL:-true}" = "true" ]; then
    MADARA_ARGS+=("--rpc-external")
    echo "🌐 RPC exposed externally on port ${RPC_PORT:-9944}"
fi

# Add RPC CORS
if [ -n "${RPC_CORS:-all}" ] && [ "${RPC_CORS}" != "none" ]; then
    MADARA_ARGS+=("--rpc-cors" "${RPC_CORS}")
fi

# Add L1 endpoint if provided
if [ -n "${L1_ENDPOINT}" ]; then
    MADARA_ARGS+=("--l1-endpoint" "${L1_ENDPOINT}")
    echo "🔗 L1 endpoint: ${L1_ENDPOINT}"
fi

# Add extra arguments if provided
if [ -n "${EXTRA_ARGS}" ]; then
    MADARA_ARGS+=(${EXTRA_ARGS})
    echo "⚙️ Extra arguments: ${EXTRA_ARGS}"
fi

echo "📋 Configuration:"
echo "  Network: ${NETWORK:-mainnet}"
echo "  Name: ${NODE_NAME:-DappNode-Madara}"
echo "  RPC Port: ${RPC_PORT:-9944}"
echo "  Base Path: ${MADARA_BASE_PATH:-/data}"

# Ensure data directory exists
mkdir -p "${MADARA_BASE_PATH:-/data}"

# Execute Madara with CLI arguments (just like the docs example)
echo "🚀 Starting Madara with CLI arguments..."
echo "Command: madara ${MADARA_ARGS[*]}"
exec madara "${MADARA_ARGS[@]}"
