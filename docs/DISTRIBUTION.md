# Distribution and provenance / Distribution et provenance

The Docker Hub migration on **11 December 2026** copied the published release tags and their original manifests.

| Reference | Result |
| --- | --- |
| `ghcr.io/twtcloud/caddy-cloudflare:2.11.9` | Public, Linux amd64 and arm64 |
| `ghcr.io/twtcloud/caddy-cloudflare:latest` | Public, same manifest |
| Historical `ghcr.io/williamboglietti/caddy-cloudflare:latest` | Public, same manifest |
| `docker.io/twtcloud/caddy-cloudflare:2.11.9` and `:latest` | Public, same manifest as GHCR |

The public TWT Cloud manifest is:

```text
sha256:bf0f04a811933a3855801442ae7c3cc59ee85c1efcac5ddcb594df6faba6a4a0
```

The package page is [TWT Cloud on GHCR](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare). The source repository is [TWTCloud/caddy-cloudflare](https://github.com/TWTCloud/caddy-cloudflare).

A copy preserving image bytes also preserves its historical OCI labels. The currently served image can still identify `Light Code Labs` as its OCI vendor and the personal GitHub source URL. Moving the repository or updating its README does not rewrite these labels. These links remain provenance, not a claim that the personal namespace is the preferred installation entry point.

## Security snapshot

The [published-image surveillance run](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/48635566549) checked the historical Docker Hub and GHCR references serving the same digest. It reported **seven HIGH findings per architecture**, across three distinct CVEs, with fixes available for BusyBox and OpenSSL packages. It runs in report-only mode (`--exit-code 0`); its successful conclusion records the scan completion. The separate publication gate is configured to fail on HIGH/CRITICAL findings, and the publication workflow remains disabled.

This registry/link correction preserves the image bytes and does not fix those findings or establish production readiness. An image update and qualification belong to a separate release scope.

## Publication circuit

The build workflow remains disabled and is configured to publish to the TWT Cloud namespace on Docker Hub. The daily scan reads the TWT Cloud images on both registries. The mirror copies release tags and excludes the temporary `candidate-*` tags used in CI.

## Repères en français

Les images de version sont disponibles sur GHCR et Docker Hub dans l’espace TWT Cloud. Les deux architectures et les digests sont préservés. Le workflow de publication reste désactivé. Le [visuel](BRANDING.md) est une création originale sous MIT.
