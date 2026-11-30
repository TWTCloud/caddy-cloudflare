# Third-party software

The Dockerfile, automation, and documentation authored for this repository are distributed under the [MIT license](LICENSE). The resulting container image includes independently licensed software.

| Component | License and source |
| --- | --- |
| Caddy | [Apache-2.0](https://github.com/caddyserver/caddy/blob/master/LICENSE). [Source and release tags](https://github.com/caddyserver/caddy/releases). |
| Cloudflare DNS module for Caddy | [Apache-2.0](https://github.com/caddy-dns/cloudflare/blob/master/LICENSE). [Source and release tags](https://github.com/caddy-dns/cloudflare/releases). |
| Runtime base and OS packages | The [official Caddy image build](https://github.com/caddyserver/caddy-docker) uses [Alpine Linux](https://alpinelinux.org/). Its packages retain their individual licenses. See [Alpine's package index](https://pkgs.alpinelinux.org/packages). |
| Other Go modules compiled into the Caddy binary | Each module retains its own license. The binary reports module identities and resolved versions through `caddy build-info`. |

Inspect the exact image tag or digest of interest. `caddy version` identifies the Caddy release, `caddy build-info` identifies the compiled Go modules, and `apk info -v` lists installed Alpine package versions. The [maintenance guide](docs/MAINTENANCE.md) explains how the build selects component versions and base image digests.

Caddy and Cloudflare are the names of their respective upstream projects or services. TWT Cloud maintains this packaging independently.

## Composants tiers

La [licence MIT](LICENSE) couvre les fichiers de packaging, d’automatisation et de documentation propres à ce dépôt. Caddy et le module DNS Cloudflare sont chacun sous licence Apache-2.0. Les modules Go et les paquets Alpine conservent leurs licences respectives. Le tableau donne les liens vers les sources et les licences amont. Utilisez l’empreinte ou le tag de l’image concernée et les commandes ci-dessus pour retrouver les versions embarquées.
