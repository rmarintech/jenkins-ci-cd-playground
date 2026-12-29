#!/usr/bin/env bash

set -euo pipefail

MODE="${1:---dry-run}"

if [[ "$MODE" != "--dry-run" && "$MODE" != "--apply" ]]; then
    echo "Usage: $0 [--dry-run|--apply]"
    exit 1
fi

APP_NAME="jenkins-ci-cd-playground"
GHCR_REPO="ghcr.io/rmarintech/$APP_NAME"

# Obtener imágenes del proyecto con sus versiones.
PROJECT_IMAGES=$(docker image ls --no-trunc \
    --format '{{.Repository}} {{.Tag}} {{.ID}}' |
    awk -v app="$APP_NAME" -v repo="$GHCR_REPO" '
        ($1 == app || $1 == repo) && $2 ~ /^1[.]0[.][0-9]+$/ {
            split($2, tag, ".")
            print tag[3], $1 ":" $2, $3
        }
    ')

# Obtener los cinco números de build más recientes.
KEEP_BUILDS=$(printf '%s\n' "$PROJECT_IMAGES" |
    awk '{print $1}' |
    sort -run |
    awk 'NR <= 5')

# Obtener imágenes asociadas a cualquier contenedor.
CONTAINER_IDS=$(docker ps -aq)
PROTECTED_IMAGES=""

if [ -n "$CONTAINER_IDS" ]; then
    PROTECTED_IMAGES=$(docker inspect \
        --type container \
        --format '{{.Image}}' $CONTAINER_IDS)
fi

# Evaluar cada referencia sin eliminarla.
while read -r BUILD IMAGE IMAGE_ID; do

    [ -n "$IMAGE" ] || continue

    if grep -Fxq "$IMAGE_ID" <<< "$PROTECTED_IMAGES"; then
        echo "KEEP (container): $IMAGE"

    elif grep -Fxq "$BUILD" <<< "$KEEP_BUILDS"; then
        echo "KEEP (recent): $IMAGE"

    else
        if [ "$MODE" = "--apply" ]; then
            echo "Deleting: $IMAGE"
            docker image rm "$IMAGE"
        else
            echo "DRY RUN - DELETE: $IMAGE"
        fi
    fi

done <<< "$PROJECT_IMAGES"