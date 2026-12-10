# Distribution and provenance / Distribution et provenance

Checked anonymously on **10 December 2026**. No container was rebuilt or promoted for this presentation change.

| Reference | Result |
| --- | --- |
| `ghcr.io/twtcloud/caddy-cloudflare:2.11.9` | Public, Linux amd64 and arm64 |
| `ghcr.io/twtcloud/caddy-cloudflare:latest` | Public, same manifest |
| Historical `docker.io/williamboglietti/caddy-cloudflare` | Public; 27 tags listed |
| Historical `ghcr.io/williamboglietti/caddy-cloudflare:latest` | Public, same manifest |
| `docker.io/twtcloud/caddy-cloudflare` | No anonymous public repository/tags (HTTP 404) |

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

The build workflow in this repository is disabled at the check date. Its configured outputs remain the personal Docker Hub and GHCR namespaces. Pull request validation is separate, read-only and does not publish images. The active daily scan also targets the historical namespaces and does not rewrite them. The current repository contains no Docker Hub description synchronization workflow.

This change only points users to the existing public TWT Cloud GHCR image and improves versioned documentation. Enabling or migrating the producer, creating the TWT Docker Hub repository, changing credentials, or adding a description synchronization job are separate operations. Do not replace commands with an unavailable registry endpoint.

## Repères en français

L’installation recommandée utilise désormais le paquet GHCR public de TWT Cloud. Les deux architectures et les tags cités ont été vérifiés anonymement. Les liens personnels sont conservés comme canaux historiques et provenance. L’empreinte est identique ; ni le binaire, ni les tags, ni les métadonnées embarquées n’ont été modifiés.

Le workflow de publication est désactivé et sa configuration reste historique. La fusion de cette présentation ne le réactive pas, ne publie pas d’image et ne remplit pas automatiquement l’Overview Docker Hub. Le [visuel](BRANDING.md) est une création originale sous MIT, sans reprise de logo tiers.
