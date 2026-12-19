FROM ghcr.io/aliuq/devcontainer:core

ARG ORCA_VERSION="1.4.315"

ENV PATH="/opt/orca-server/bin:$MISE_DATA_DIR/shims:$PATH"

RUN set -eux; \
    arch=$(dpkg --print-architecture); \
    case "$arch" in \
        amd64) ORCA_ARCH=x64 ;; \
        arm64) ORCA_ARCH=arm64 ;; \
        *) echo "Unsupported architecture: $arch" >&2; exit 1 ;; \
    esac; \
    archive="orca-server-linux-${ORCA_ARCH}.tar.gz"; \
    release_url="https://github.com/stablyai/orca/releases/download/v${ORCA_VERSION}"; \
    curl -fsSL "${release_url}/${archive}" -o "/tmp/${archive}"; \
    sudo mkdir -p /opt/orca-server; \
    sudo tar -xzf "/tmp/${archive}" -C /opt/orca-server --strip-components=1; \
    rm -f "/tmp/${archive}"

# tailscale@latest 按 GitHub release 解析版本，可能指向尚未发布 Linux 压缩包的版本，改用官方稳定版清单中的 Linux 版本
RUN set -eux; \
    tailscale_version=$(curl -fsSL 'https://pkgs.tailscale.com/stable/?mode=json' | jq -er '.TarballsVersion'); \
    mise use -g -y "tailscale@${tailscale_version}"; \
    zsh -c 'source "$HOME/.zshrc"; omz plugin enable starship';

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN sudo chmod 0755 /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]

VOLUME /root/.config/orca
VOLUME /root/orca
VOLUME /var/lib/tailscale

EXPOSE 6768
