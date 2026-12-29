# Caddy Cloudflare

![Caddy Cloudflare, a TWT Cloud community container image](docs/caddy-cloudflare.png)

A container image that adds the [Cloudflare DNS module](https://github.com/caddy-dns/cloudflare) to [Caddy](https://caddyserver.com/) for ACME DNS-01 validation and wildcard certificates.

[Lire en français](README.fr.md)

**Maintained by TWT Cloud** · Community image for `linux/amd64` and `linux/arm64`.

[Pull from TWT Cloud](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare) · [Versions and provenance](docs/DISTRIBUTION.md) · [Support](https://github.com/TWTCloud/caddy-cloudflare/issues)

Caddy with the Cloudflare DNS provider included, ready for TLS and wildcard certificates. Certificate data persists in Docker volumes. This independent packaging is not an official Caddy or Cloudflare distribution.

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
    image: ghcr.io/twtcloud/caddy-cloudflare:2.11.9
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

| Distribution | Public image |
| --- | --- |
| **TWT Cloud / GHCR** | [`ghcr.io/twtcloud/caddy-cloudflare`](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare) |
| **TWT Cloud / Docker Hub** | [`docker.io/twtcloud/caddy-cloudflare`](https://hub.docker.com/r/twtcloud/caddy-cloudflare) |
| Historical GHCR | [`ghcr.io/williamboglietti/caddy-cloudflare`](https://github.com/users/williamboglietti/packages/container/package/caddy-cloudflare) |

The quick start uses the TWT Cloud registry and the available `2.11.9` tag. Use `latest` to follow the moving tag, or a digest to pin exact bytes. On 29 December 2026, `2.11.9` and `latest` served the following manifest for Linux `amd64` and `arm64` on both TWT Cloud registries.

```text
ghcr.io/twtcloud/caddy-cloudflare@sha256:a92410efd295e6f9d97140b39274ab4c60a94591c690583ffdf8ec9d1ffb50a4
```

See the [distribution notes](docs/DISTRIBUTION.md) for the publication record and earlier digests.

The scan on 29 December 2026 found **no HIGH or CRITICAL finding** for this digest on either architecture. The count can change as vulnerability databases are updated. [Scan results](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/52525627121) · [Daily scans](https://github.com/TWTCloud/caddy-cloudflare/actions/workflows/scan-published.yml)

## Maintenance

Pull request CI checks the scripts and documentation. Image changes also undergo native amd64/arm64 builds and scans, without publishing the candidates.

The build workflow checks for new Caddy, module and base image versions every six hours, and rebuilds the image every Monday to pick up package updates. It publishes only when neither architecture has a HIGH or CRITICAL finding. The separate daily scan checks the published TWT Cloud images on both registries. The [maintenance guide in French](docs/MAINTENANCE.md) explains the publication checks.

## Support and contributions

Use [GitHub Issues](https://github.com/TWTCloud/caddy-cloudflare/issues) for bugs in the image or its documentation. See [Contributing](CONTRIBUTING.md) for local checks and the [security policy](SECURITY.md) to report a vulnerability privately.

## Licenses

This repository's packaging and documentation use the [MIT license](LICENSE). Caddy, its Cloudflare module, and the runtime components retain their own licenses. See the [third-party notice](NOTICE.md).
