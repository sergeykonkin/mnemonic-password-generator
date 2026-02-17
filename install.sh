#!/bin/sh
set -eu

IMAGE_TAG="mnemonic-password-generator"
PLATFORM="linux/amd64"

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

docker build --platform "$PLATFORM" -t "$IMAGE_TAG" "$SCRIPT_DIR"

BIN_DIR="${HOME}/.local/bin"
WRAPPER_PATH="${BIN_DIR}/mnemonic-password-generator"

mkdir -p "$BIN_DIR"

cat >"$WRAPPER_PATH" <<EOF
#!/bin/sh
set -eu
exec docker run --rm --platform ${PLATFORM} ${IMAGE_TAG} "\$@"
EOF

chmod +x "$WRAPPER_PATH"

printf 'Installed wrapper: %s\n' "$WRAPPER_PATH"
