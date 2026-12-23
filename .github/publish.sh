#!/bin/bash
# Publish the local image devenv:<tag> to both registries.
# Usage: publish.sh <tag> [semester-tag]
# The semester tag is fixed: publishing fails if it already exists.
set -euo pipefail

tag="$1"
semester_tag="${2:-}"
images=("$GHCR_IMAGE" "$DOCKERHUB_IMAGE")

if [ -n "$semester_tag" ]; then
    if ! [[ "$semester_tag" =~ ^fomaud-(ws|ss)[0-9]{4}$ ]]; then
        echo "::error::Invalid semester tag '$semester_tag', expected e.g. fomaud-ws2026"
        exit 1
    fi
    for image in "${images[@]}"; do
        if output=$(docker buildx imagetools inspect "$image:$semester_tag" 2>&1); then
            echo "::error::$image:$semester_tag already exists and must not be changed"
            exit 1
        elif ! grep -qiE 'not found|manifest unknown' <<< "$output"; then
            echo "::error::Cannot check $image:$semester_tag: $output"
            exit 1
        fi
    done
fi

for image in "${images[@]}"; do
    for target in "$tag" ${semester_tag:+"$semester_tag"}; do
        docker tag "devenv:$tag" "$image:$target"
        docker push "$image:$target"
    done
done
