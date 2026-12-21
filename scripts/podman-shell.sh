#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE_NAME="afanty-r16-builder:trixie"

if ! podman image exists "${IMAGE_NAME}"; then
    echo ">>> Building Podman image ${IMAGE_NAME}..."
    podman build -t "${IMAGE_NAME}" -f "${REPO_ROOT}/Containerfile" "${REPO_ROOT}"
fi

exec podman run --rm -it \
    --userns=keep-id \
    -v "${REPO_ROOT}:/work:Z" \
    -w /work \
    "${IMAGE_NAME}" "$@"
