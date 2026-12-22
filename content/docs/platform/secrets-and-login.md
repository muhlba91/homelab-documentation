---
title: Secrets and Login
weight: 3
---

## Secrets

[Vault](https://www.vaultproject.io) on the [Core](../sites/core.md) server is the central store for secrets.

| Consumer | Access |
| --- | --- |
| Clusters | External Secrets Operator copies secrets from Vault into Kubernetes |
| GitHub Actions | Short-lived login with the workflow's identity, no stored credentials |
| Local development | [fnox](https://fnox.jdx.dev) loads the secrets a repository needs |

Secrets that must be in Git are encrypted with a key in Google Cloud KMS, either by [SOPS](https://getsops.io) or by Pulumi.

Core itself cannot read from Vault, because it creates it. Its secrets come from Google Secret Manager.

## Login

Applications with single sign-on use [ZITADEL](https://zitadel.com) Cloud as the identity provider. It is hosted outside the homelab, so logins do not depend on a cluster.
