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
| Docker Hub historique | [`docker.io/williamboglietti/caddy-cloudflare`](https://hub.docker.com/r/williamboglietti/caddy-cloudflare) |
| GHCR historique | [`ghcr.io/williamboglietti/caddy-cloudflare`](https://github.com/users/williamboglietti/packages/container/package/caddy-cloudflare) |

Le démarrage rapide utilise le registre TWT Cloud et le tag disponible `2.11.9`. `latest` permet de suivre le tag mobile ; une empreinte fige les octets exacts. Le 10 décembre 2026, `2.11.9` et `latest` du registre TWT Cloud servent le même manifeste, pour Linux `amd64` et `arm64` :

```text
ghcr.io/twtcloud/caddy-cloudflare@sha256:bf0f04a811933a3855801442ae7c3cc59ee85c1efcac5ddcb594df6faba6a4a0
```

Les registres personnels restent des canaux historiques disponibles et des références de provenance. Le dépôt Docker Hub `twtcloud/caddy-cloudflare` n’est pas encore accessible publiquement à cette date : utilisez GHCR TWT Cloud. Une copie exacte préserve aussi les anciennes métadonnées OCI ; voir les [notes de distribution](docs/DISTRIBUTION.md).

**Sécurité, relevé du 10 décembre 2026 :** le [scan de surveillance](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/48635566549) du digest distribué signale sept constats HIGH par architecture. Ce scan produit un rapport ; la publication reste désactivée.

## Maintenance

La CI des pull requests contrôle les scripts et la documentation ; les changements d’image passent aussi les constructions et scans natifs amd64/arm64. Elle ne publie pas les candidates.

Le workflow de construction possède une programmation toutes les six heures, mais sa publication est **désactivée au relevé du 10 décembre 2026**. Sa configuration historique cible encore les registres personnels. Ce changement de présentation ne le réactive pas et ne migre pas ses destinations. Le scan quotidien des images historiques est distinct et ne les modifie pas. Le [guide de maintenance](docs/MAINTENANCE.md) décrit le circuit et ses limites.

## Assistance et contributions

Utilisez les [issues GitHub](https://github.com/TWTCloud/caddy-cloudflare/issues) pour signaler un problème dans l’image ou sa documentation. Le [guide de contribution](CONTRIBUTING.md) indique les vérifications locales. La [politique de sécurité](SECURITY.md) explique comment signaler une vulnérabilité en privé.

## Licences

Les fichiers de packaging et la documentation de ce dépôt sont sous [licence MIT](LICENSE). Caddy, son module Cloudflare et les composants d’exécution conservent leurs propres licences. Consultez la [notice des composants tiers](NOTICE.md).
