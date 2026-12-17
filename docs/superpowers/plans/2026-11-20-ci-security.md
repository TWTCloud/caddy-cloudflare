# CI et surveillance des images Implementation Plan

> **For agentic workers:** Use superpowers:executing-plans to implement and verify each task.

**Goal:** Surveiller les images publiées et protéger les modifications tout en conservant ARM.

**Architecture:** Les scans de candidates restent bloquants pour les vulnérabilités corrigibles ; un rapport partagé signale les autres. Un workflow séparé scanne quotidiennement Docker Hub et GHCR sur les deux architectures. Un contrôle final agrège la classification du diff et la CI applicable.

**Tech Stack:** GitHub Actions, Trivy, Python, Dependabot.

**Spec:** docs/superpowers/specs/2026-11-20-ci-security-design.md

## Global Constraints

- Préserver les publications multiarchitecture et la politique Trivy existante.
- Ne jamais autoriser une erreur ou un contrôle absent à produire un succès CI.

## Tasks

- [x] Tester puis implémenter la classification documentaire et le rapport Trivy.
  Preuve : `scripts/classify_changes.py`, `scripts/trivy_report.py` et leurs tests dans `tests/test_security_ci.py`.
- [x] Ajouter Dependabot, le scan quotidien et le contrôle final des PR ; documenter.
  Preuve : `.github/dependabot.yml`, `.github/workflows/scan-published.yml`, le job `CI complete` et `docs/MAINTENANCE.md`.
- [x] Vérifier tests, workflow et CI distante ; publier la PR actualisée.
  Preuve : [PR 9](https://github.com/TWTCloud/caddy-cloudflare/pull/9), fusionnée le 20 novembre 2026 après une [CI verte](https://github.com/TWTCloud/caddy-cloudflare/actions/runs/44818966485).
- [x] Activer et vérifier les alertes Dependabot et les règles GitHub après validation de la CI.
  Preuve : réglages relus par l'API GitHub le 17 décembre 2026. Les alertes Dependabot sont actives ; la règle `main-ci-complete`, active depuis le 20 novembre 2026, impose `CI complete` sur `main`.
