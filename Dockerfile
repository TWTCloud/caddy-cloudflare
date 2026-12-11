# Caddy avec le module DNS Cloudflare (DNS-01 ACME challenge).
# Caddy est compilé depuis sa release officielle, avec les images officielles
# builder et runtime les plus récentes disponibles comme environnement de base.
ARG CADDY_VERSION=2.11.9
ARG CADDY_BUILDER_IMAGE=caddy:2.11.9-builder
ARG CADDY_RUNTIME_IMAGE=caddy:2.11.9
ARG CLOUDFLARE_DNS_VERSION=latest

FROM ${CADDY_BUILDER_IMAGE} AS builder
ARG CADDY_VERSION
ARG CLOUDFLARE_DNS_VERSION
# Le commit ciblé de Smallstep Certificates adopte Crypto v0.92.0 et go-jose/v4.
# Les remplacements de Certificates et compress ciblent les versions affectées.
RUN xcaddy build v${CADDY_VERSION} \
    --with github.com/caddy-dns/cloudflare@${CLOUDFLARE_DNS_VERSION} \
    --replace github.com/smallstep/certificates@v0.30.2=github.com/smallstep/certificates@v0.30.3-0.20261105204752-cddde30af36e \
    --replace github.com/go-jose/go-jose/v4=github.com/go-jose/go-jose/v4@v4.1.9 \
    --replace github.com/klauspost/compress@v1.20.1=github.com/klauspost/compress@v1.20.2 \
    --replace golang.org/x/net=golang.org/x/net@v0.62.0

# Vérifie le binaire de chaque plateforme avant de l'embarquer dans l'image.
RUN set -e; \
    if [ "${CADDY_VERSION}" = "2.11.9" ]; then \
      build_info="$(go version -m /usr/bin/caddy)"; \
      printf '%s\n' "$build_info" | grep -F 'go.step.sm/crypto'; \
      if printf '%s\n' "$build_info" | grep -Fq 'github.com/go-jose/go-jose/v3'; then \
        echo 'go-jose/v3 est encore présent dans le binaire Caddy 2.11.9.' >&2; \
        exit 1; \
      fi; \
    fi

FROM ${CADDY_RUNTIME_IMAGE}
LABEL org.opencontainers.image.vendor="TWT Cloud" \
      org.opencontainers.image.source="https://github.com/TWTCloud/caddy-cloudflare" \
      org.opencontainers.image.url="https://github.com/TWTCloud/caddy-cloudflare"
# Met à jour les paquets Alpine, même si l'image officielle de Caddy vient
# d'être publiée avant la mise à disposition des correctifs dans sa base.
# Refuse aussi les anciennes versions corrigibles observées le 10 décembre :
# CVE-2026-140044 (BusyBox), CVE-2026-107494 et CVE-2026-124709 (OpenSSL).
# Le contrôle porte sur les versions installées, sans ajouter de verrou APK.
RUN set -eu; \
    apk upgrade --no-cache; \
    installed_packages="$(apk info -v)"; \
    for requirement in \
        busybox:1.37.0-r32 \
        busybox-binsh:1.37.0-r32 \
        ssl_client:1.37.0-r32 \
        libcrypto3:3.5.10-r0 \
        libssl3:3.5.10-r0; do \
      package="${requirement%%:*}"; \
      minimum="${requirement#*:}"; \
      installed="$(printf '%s\n' "$installed_packages" \
        | sed -n "s/^${package}-\\([0-9][^[:space:]]*\\)$/\\1/p")"; \
      if [ -z "$installed" ]; then \
        printf 'Paquet APK installé introuvable : %s\n' "$package" >&2; exit 1; \
      fi; \
      comparison="$(apk version -t "$installed" "$minimum")"; \
      case "$comparison" in \
        '='|'>') ;; \
        *) printf 'Version APK refusée : %s %s (minimum %s)\n' \
             "$package" "$installed" "$minimum" >&2; exit 1 ;; \
      esac; \
      printf 'Version APK vérifiée : %s %s (minimum %s)\n' \
        "$package" "$installed" "$minimum"; \
    done
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
