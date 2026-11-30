# Caddy Cloudflare

Image conteneur qui ajoute le [module DNS Cloudflare](https://github.com/caddy-dns/cloudflare) à [Caddy](https://caddyserver.com/) pour la validation ACME DNS-01 et les certificats wildcard.

[Read in English](README.md)

**Statut** · Projet maintenu par TWT Cloud. Image communautaire pour Linux sur `amd64` et `arm64`.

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

Conservez le volume `caddy_data`. Il stocke les certificats et les clés du compte ACME.

## Images et versions

| Registre | Image |
| --- | --- |
| [Docker Hub](https://hub.docker.com/r/williamboglietti/caddy-cloudflare) | `docker.io/williamboglietti/caddy-cloudflare` |
| [GitHub Container Registry](https://github.com/users/williamboglietti/packages/container/package/caddy-cloudflare) | `ghcr.io/williamboglietti/caddy-cloudflare` |

Utilisez `latest` pour suivre la version de Caddy publiée, un tag de version tel que `2.11.9` pour sélectionner une version de Caddy ou une empreinte d’image pour figer une construction précise. Les deux registres publient les images pour `linux/amd64` et `linux/arm64`.

## Maintenance

GitHub Actions recherche les mises à jour de Caddy et du module Cloudflare toutes les six heures. La construction vérifie le binaire, le module et un Caddyfile sur les deux architectures. Trivy bloque la publication en présence de vulnérabilités élevées ou critiques et analyse chaque jour les images `latest` publiées sur les deux registres. Le [guide de maintenance](docs/MAINTENANCE.md) détaille le choix des versions, la provenance des constructions et la publication.

## Assistance et contributions

Utilisez les [issues GitHub](https://github.com/TWTCloud/caddy-cloudflare/issues) pour signaler un problème dans l’image ou sa documentation. Le [guide de contribution](CONTRIBUTING.md) indique les vérifications locales. La [politique de sécurité](SECURITY.md) explique comment signaler une vulnérabilité en privé.

## Licences

Les fichiers de packaging et la documentation de ce dépôt sont sous [licence MIT](LICENSE). Caddy, son module Cloudflare et les composants d’exécution conservent leurs propres licences. Consultez la [notice des composants tiers](NOTICE.md).
