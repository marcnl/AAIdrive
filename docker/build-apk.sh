#!/bin/bash
# Usage: docker/build-apk.sh   (client id from spotify.properties, or AndroidAutoIdrive_SpotifyApiKey=<id> to override)
# Produces docker/out/*.apk. Everything (SDK, Gradle cache, signing key) lives in docker volumes.
set -euo pipefail
cd "$(dirname "$0")/.."
docker build -t aaidrive-builder docker
mkdir -p docker/out
docker run --rm \
    -v "$PWD":/src:ro \
    -v "$PWD/docker/out":/out \
    -v aaidrive-work:/work \
    -v aaidrive-gradle:/root/.gradle \
    -v aaidrive-android:/root/.android \
    -e HOST_UID="$(id -u)" -e HOST_GID="$(id -g)" \
    ${AndroidAutoIdrive_SpotifyApiKey:+-e AndroidAutoIdrive_SpotifyApiKey="$AndroidAutoIdrive_SpotifyApiKey"} \
    -e GRADLE_TASK="${GRADLE_TASK:-assembleNomapNonalyticsFullDebug}" \
    aaidrive-builder
