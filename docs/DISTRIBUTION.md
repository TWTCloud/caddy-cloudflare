# Distribution and provenance / Distribution et provenance

The weekly rebuild published the image on **28 December 2026** after both architectures passed their scan. [Build workflow run](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/52295552841)

| Reference | Result |
| --- | --- |
| `ghcr.io/twtcloud/caddy-cloudflare` tags `2.11.9`, `2.11`, `2` and `latest` | Public, Linux amd64 and arm64 |
| `docker.io/twtcloud/caddy-cloudflare` tags `2.11.9`, `2.11`, `2` and `latest` | Public, same manifest as GHCR |
| Historical `ghcr.io/williamboglietti/caddy-cloudflare` | Public, no longer updated |

The eight tags across both registries resolved to the following TWT Cloud manifest on 29 December 2026.

```text
sha256:a92410efd295e6f9d97140b39274ab4c60a94591c690583ffdf8ec9d1ffb50a4
```

The package page is [TWT Cloud on GHCR](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare). The source repository is [TWTCloud/caddy-cloudflare](https://github.com/TWTCloud/caddy-cloudflare).

The previous TWT Cloud manifest is `sha256:3ed14483789cc52ba72bb9e9c17bb370c05fe96566f4f1ed61695965162430a9`. [Publication on 27 December 2026](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/52130811669)

The earlier manifest, copied unchanged to Docker Hub on 11 December 2026, is `sha256:bf0f04a811933a3855801442ae7c3cc59ee85c1efcac5ddcb594df6faba6a4a0`. The `v2.11.9` tag and the historical personal namespace still serve it. Its OCI labels can identify `Light Code Labs` as vendor and the personal GitHub source URL. Use one of the tags above to receive updates.

## Security snapshot

The four reports on **29 December 2026** identify the manifest above and show **no HIGH or CRITICAL finding** for `latest` on Docker Hub and GHCR, on amd64 and arm64. [Published-image surveillance run](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/52525627121)

This is a dated result. New advisories can appear without any change to the image. The [daily scan](https://github.com/TWTCloud/caddy-cloudflare/actions/workflows/scan-published.yml) has the current count. It runs in report-only mode (`--exit-code 0`), so its successful conclusion only records that the scan completed.

## Publication circuit

The build workflow publishes to the TWT Cloud namespace on Docker Hub and GHCR. It checks for new versions every six hours and rebuilds the image every Monday. A HIGH or CRITICAL finding on either architecture blocks the publication. `candidate-*` tags are temporary build references, not releases. The daily scan reads the TWT Cloud images on both registries.

## Repères en français

Les images de version sont disponibles sur GHCR et Docker Hub dans l’espace TWT Cloud, pour amd64 et arm64. Le scan du 29 décembre 2026 n’a relevé aucun constat HIGH ou CRITICAL sur l’image reconstruite le 28 décembre. L’image est reconstruite chaque lundi. L’ancien espace personnel GHCR et le tag `v2.11.9` ne sont plus mis à jour. Le visuel est une création originale sous MIT. [Détail du scan](#security-snapshot) · [Visuel](BRANDING.md)
