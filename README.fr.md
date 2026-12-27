# Caddy Cloudflare

![Caddy Cloudflare, a TWT Cloud community container image](docs/caddy-cloudflare.png)

Image conteneur qui ajoute le [module DNS Cloudflare](https://github.com/caddy-dns/cloudflare) à [Caddy](https://caddyserver.com/) pour la validation ACME DNS-01 et les certificats wildcard.

[Read in English](README.md)

**Maintenu par TWT Cloud** · Image communautaire pour `linux/amd64` et `linux/arm64`.

[Image publique TWT Cloud](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare) · [Versions et provenance](docs/DISTRIBUTION.md) · [Assistance](https://github.com/TWTCloud/caddy-cloudflare/issues)

Caddy prêt à utiliser avec le fournisseur DNS Cloudflare, pour les certificats TLS et les domaines wildcard. Les données de certificats persistent dans des volumes Docker. Ce packaging indépendant n’est pas une distribution officielle de Caddy ou de Cloudflare.

## Démarrage rapide

Il vous faut Docker avec Compose, un domaine géré dans le DNS de Cloudflare et un jeton d’API limité à cette zone avec les droits `Zone → Zone → Read` et `Zone → DNS → Edit`. Dans un dossier de travail, créez un fichier `.env` et associez votre jeton à la variable `CF_API_TOKEN`. Gardez ce fichier hors de Git.

Créez un `Caddyfile` en remplaçant `example.com` par votre domaine.

```caddyfile
example.com {
	tls {
		dns cloudflare {env.CF_API_TOKEN}
	}
	respond "Hello from Caddy"
}
```

Pour demander un certificat wildcard, utilisez `*.example.com` comme adresse du site. DNS-01 vérifie le contrôle du domaine par le DNS. Gardez ouverts les ports nécessaires pour servir le trafic.

Créez `compose.yaml` dans le même dossier.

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

Conservez le volume `caddy_data`. Il stocke les certificats et les clés du compte ACME.

## Images et versions

| Distribution | Image publique |
| --- | --- |
| **TWT Cloud / GHCR** | [`ghcr.io/twtcloud/caddy-cloudflare`](https://github.com/orgs/TWTCloud/packages/container/package/caddy-cloudflare) |
| **TWT Cloud / Docker Hub** | [`docker.io/twtcloud/caddy-cloudflare`](https://hub.docker.com/r/twtcloud/caddy-cloudflare) |
| GHCR historique | [`ghcr.io/williamboglietti/caddy-cloudflare`](https://github.com/users/williamboglietti/packages/container/package/caddy-cloudflare) |

Le démarrage rapide utilise le registre TWT Cloud et le tag disponible `2.11.9`. `latest` permet de suivre le tag mobile ; une empreinte fige les octets exacts. Le 10 décembre 2026, `2.11.9` et `latest` du registre TWT Cloud servent le même manifeste, pour Linux `amd64` et `arm64` :

```text
ghcr.io/twtcloud/caddy-cloudflare@sha256:bf0f04a811933a3855801442ae7c3cc59ee85c1efcac5ddcb594df6faba6a4a0
```

La migration Docker Hub préserve les digests des versions et les métadonnées OCI historiques. Voir les [notes de distribution](docs/DISTRIBUTION.md).

**Sécurité, relevé du 17 décembre 2026 :** le [scan de surveillance](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/50039573319) du digest distribué signale **19 constats HIGH par architecture** (11 CVE distinctes), tous corrigés en amont. L’image publiée ne contient pas ces correctifs : ce qui est fusionné sur `main` n’atteint les utilisateurs qu’à la publication d’une nouvelle image, et la publication reste désactivée. Le nombre évolue avec les bases de vulnérabilités ; le [scan quotidien](https://github.com/TWTCloud/caddy-cloudflare/actions/workflows/scan-published.yml) donne le chiffre courant et le [relevé de sécurité](docs/DISTRIBUTION.md#security-snapshot) le détail.

## Maintenance

La CI des pull requests contrôle les scripts et la documentation ; les changements d’image passent aussi les constructions et scans natifs amd64/arm64. Elle ne publie pas les candidates.

Le workflow de construction reste **désactivé**. Sa destination Docker Hub est `twtcloud/caddy-cloudflare`. Le scan quotidien contrôle les images TWT Cloud publiées sur les deux registres. Le [guide de maintenance](docs/MAINTENANCE.md) décrit les contrôles de publication.

## Assistance et contributions

Utilisez les [issues GitHub](https://github.com/TWTCloud/caddy-cloudflare/issues) pour signaler un problème dans l’image ou sa documentation. Le [guide de contribution](CONTRIBUTING.md) indique les vérifications locales. La [politique de sécurité](SECURITY.md) explique comment signaler une vulnérabilité en privé.

## Licences

Les fichiers de packaging et la documentation de ce dépôt sont sous [licence MIT](LICENSE). Caddy, son module Cloudflare et les composants d’exécution conservent leurs propres licences. Consultez la [notice des composants tiers](NOTICE.md).
