#!/usr/bin/env bash

REPO="ghcr.io/madara-alliance/madara"

# Obtener todas las tags
TAGS=$(curl -s "https://ghcr.io/v2/madara-alliance/madara/tags/list" | jq -r '.tags[]')

echo "Buscando tags con amd64 en $REPO..."

for TAG in $TAGS; do
    # Inspecciona el manifest de la tag
    MANIFEST=$(docker manifest inspect "$REPO:$TAG" 2>/dev/null)
    if [ $? -ne 0 ]; then
        continue
    fi

    # Comprueba si hay amd64
    AMD64_PRESENT=$(echo "$MANIFEST" | jq '.manifests[]?.platform.architecture' 2>/dev/null | grep amd64)
    if [ ! -z "$AMD64_PRESENT" ]; then
        echo "Tag $TAG soporta amd64"
    fi
done
