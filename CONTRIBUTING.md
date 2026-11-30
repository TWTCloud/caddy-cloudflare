# Contributing

Open a [GitHub issue](https://github.com/TWTCloud/caddy-cloudflare/issues/new/choose) for packaging bugs, documentation problems, and proposals. Include the image reference, architecture, and steps to reproduce. Follow the [security policy](SECURITY.md) for vulnerabilities.

Submit pull requests against `main`. For documentation changes, update both README versions when their shared instructions change. For changes to the image or workflows, run the helper tests locally and let the pull request checks validate the build on both architectures. The [maintenance guide](docs/MAINTENANCE.md) explains the build and release process.

```sh
python3 -m unittest discover -s tests -v
```

## Contribuer

Ouvrez une [issue GitHub](https://github.com/TWTCloud/caddy-cloudflare/issues/new/choose) pour les problèmes de packaging ou de documentation et les propositions. Indiquez la référence de l’image, son architecture et les étapes pour reproduire le problème. Suivez la [politique de sécurité](SECURITY.md) pour les vulnérabilités.

Proposez vos modifications sur `main`. Mettez à jour les deux README si les instructions communes changent. Si la modification touche l’image ou les workflows, lancez les tests ci-dessus. Les contrôles de la PR valident la construction sur les deux architectures. Le [guide de maintenance](docs/MAINTENANCE.md) décrit la construction et la publication.
