FROM --platform=linux/amd64 ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl jq tar unzip \
    && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    mkdir -p /opt/bin /tmp/mnemonicode /tmp/mnemonicode/extracted; \
    release_json="$(curl -fsSL https://api.github.com/repos/singpolyma/mnemonicode/releases/latest)"; \
    asset_url="$(printf '%s' "$release_json" | jq -r '.assets[] | .browser_download_url' | grep -E 'linux.*amd64|amd64.*linux' | head -n1)"; \
    [ -n "$asset_url" ]; \
    curl -fsSL "$asset_url" -o /tmp/mnemonicode/asset; \
    if unzip -l /tmp/mnemonicode/asset >/dev/null 2>&1; then \
      unzip -oq /tmp/mnemonicode/asset -d /tmp/mnemonicode/extracted; \
    elif tar -tf /tmp/mnemonicode/asset >/dev/null 2>&1; then \
      tar -xf /tmp/mnemonicode/asset -C /tmp/mnemonicode/extracted; \
    else \
      cp /tmp/mnemonicode/asset /tmp/mnemonicode/extracted/mnencode; \
    fi; \
    mnencode_path="$(find /tmp/mnemonicode/extracted -type f -name mnencode | head -n1)"; \
    [ -n "$mnencode_path" ]; \
    install -m 0755 "$mnencode_path" /opt/bin/mnencode; \
    rm -rf /tmp/mnemonicode

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["3"]
