# Caddy Cloudflare

A container image that adds the [Cloudflare DNS module](https://github.com/caddy-dns/cloudflare) to [Caddy](https://caddyserver.com/) for ACME DNS-01 validation and wildcard certificates.

[Lire en français](README.fr.md)

**Status:** Maintained by TWT Cloud. Community build for Linux on `amd64` and `arm64`.

## Quick start

You need Docker with Compose, a domain managed in Cloudflare DNS, and a Cloudflare API token scoped to that zone with `Zone → Zone → Read` and `Zone → DNS → Edit`. In a working directory, create an `.env` file with `CF_API_TOKEN` set to your token. Keep that file out of Git.

Create a `Caddyfile`, replacing `example.com` with your domain:

```caddyfile
example.com {
	tls {
		dns cloudflare {env.CF_API_TOKEN}
	}
	respond "Hello from Caddy"
}
```

To request a wildcard certificate, use `*.example.com` as the site address. DNS-01 verifies domain control through DNS. Keep the published ports you need to serve traffic.

Create `compose.yaml` in the same directory:

```yaml
services:
  caddy:
    image: docker.io/williamboglietti/caddy-cloudflare:latest
    restart: unless-stopped
    ports:
      - "80:80"
      - "443:443"
      - "443:443/udp"
    environment:
      CF_API_TOKEN: ${CF_API_TOKEN:?Set CF_API_TOKEN in .env}
    volumes:
      - ./Caddyfile:/etc/caddy/Caddyfile:ro
      - caddy_data:/data
      - caddy_config:/config

volumes:
  caddy_data:
  caddy_config:
```

```sh
docker compose up -d
docker compose exec caddy caddy list-modules | grep -Fx dns.providers.cloudflare
```

Keep the `caddy_data` volume. It stores certificates and ACME account keys.

## Images and versions

| Registry | Image |
| --- | --- |
| [Docker Hub](https://hub.docker.com/r/williamboglietti/caddy-cloudflare) | `docker.io/williamboglietti/caddy-cloudflare` |
| [GitHub Container Registry](https://github.com/users/williamboglietti/packages/container/package/caddy-cloudflare) | `ghcr.io/williamboglietti/caddy-cloudflare` |

Use `latest` to follow the published Caddy release, a version tag such as `2.11.9` to choose a Caddy version, or an image digest to pin an exact build. Both registries publish images for `linux/amd64` and `linux/arm64`.

## Maintenance

GitHub Actions checks for updates to Caddy and the Cloudflare module every six hours. The build verifies the binary, module and a Caddyfile on both architectures. Trivy blocks publication on high or critical findings and scans both registries' published `latest` images daily. The [maintenance guide in French](docs/MAINTENANCE.md) details version selection, build provenance and release procedures.

## Support and contributions

Use [GitHub Issues](https://github.com/TWTCloud/caddy-cloudflare/issues) for bugs in the image or its documentation. See [Contributing](CONTRIBUTING.md) for local checks and the [security policy](SECURITY.md) to report a vulnerability privately.

## Licenses

This repository's packaging and documentation use the [MIT license](LICENSE). Caddy, its Cloudflare module, and the runtime components retain their own licenses. See the [third-party notice](NOTICE.md).
