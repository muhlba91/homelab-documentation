---
title: Core Services
weight: 1
---

These services run on the [Core](../sites/core.md) server and are used by all sites.

| Service | Purpose | URL |
| --- | --- | --- |
| Vault | Secrets for clusters, servers and pipelines | <https://vault.platform.muehlbachler.io> |
| NetBird | VPN between the sites and for personal devices | <https://netbird.platform.muehlbachler.io> |

## Vault

Vault stores its data on Scaleway Object Storage and unseals itself with a key in Google Cloud KMS, so it starts without manual steps. [Secrets and Login](../platform/secrets-and-login.md) describes who reads from it.

## NetBird

The whole NetBird control plane is self-hosted. It manages the tunnels described in [Site-to-Site](../network/site-to-site.md) and decides which devices may reach the sites.
