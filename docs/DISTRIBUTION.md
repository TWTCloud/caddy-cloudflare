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

**Checked 17 December 2026.** The [published-image surveillance run](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/50039573319) scanned `latest` on Docker Hub and GHCR, which serve the digest above. It reported **19 HIGH findings per architecture**, across 11 distinct CVEs, and no CRITICAL finding:

| Component | HIGH findings | Distinct CVEs | Published version | Fixed in |
| --- | --- | --- | --- | --- |
| BusyBox (`busybox`, `busybox-binsh`, `ssl_client`) | 6 | 2 | `1.37.0-r31` | `1.37.0-r33` |
| OpenSSL (`libcrypto3`, `libssl3`) | 4 | 2 | `3.5.9-r0` (amd64), `3.5.9-r1` (arm64) | `3.5.10-r0` |
| Go standard library | 6 | 6 | `1.27.4` | `1.27.5` |
| `golang.org/x/net` | 2 | 2, shared with the standard library | `0.62.0` | `0.64.0` |
| `klauspost/compress` | 1 | 1 | `1.20.1` | `1.20.2` |

**The published image contains none of these fixes.** Changes merged on `main` reach users only when a new image is published, and the publication workflow remains disabled.

The same digest had [7 findings on 10 December](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/48635566549), [8 on 11 December](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/48779370629) and [15 on 16 December](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/49834696503). The image did not change; new advisories did. The [daily scan](https://github.com/TWTCloud/caddy-cloudflare/actions/workflows/scan-published.yml) has the current count. It runs in report-only mode (`--exit-code 0`), so its successful conclusion only records that the scan completed.

### What a rebuild would leave

On 17 December 2026, [pull request 29](https://github.com/TWTCloud/caddy-cloudflare/pull/29) built unpublished candidates with `golang.org/x/net` 0.64.0 and the official builder, which ships Go 1.27.5. [Their scan](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/50043677951) reported:

- **amd64: 0 HIGH/CRITICAL findings.**
- **arm64: 3 HIGH findings**, all CVE-2026-38754 in the three BusyBox packages. On that date, Alpine 3.24 served BusyBox `1.37.0-r34` for x86_64 but still `1.37.0-r32` for aarch64.

The candidate scan rejects any HIGH/CRITICAL finding. A multi-architecture release is therefore blocked until Alpine ships `1.37.0-r33` or later for aarch64. Publishing also requires a maintainer to re-enable the workflow.

## Publication circuit

The build workflow remains disabled and is configured to publish to the TWT Cloud namespace on Docker Hub. The daily scan reads the TWT Cloud images on both registries. The mirror copies release tags and excludes the temporary `candidate-*` tags used in CI.

## Repères en français

Les images de version sont disponibles sur GHCR et Docker Hub dans l’espace TWT Cloud. Les deux architectures et les digests sont préservés. Le workflow de publication reste désactivé : l’image publiée compte 19 constats HIGH par architecture au 17 décembre 2026 et ne contient pas les correctifs disponibles ([détail](#security-snapshot)). Le [visuel](BRANDING.md) est une création originale sous MIT.
