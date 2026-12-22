---
title: DNS
weight: 3
---

## Public Zones

Public zones are hosted on Google Cloud DNS. Records come from three sources:

- **Static records:** defined in Git and applied with [octoDNS](https://github.com/octodns/octodns)
- **Servers:** created by the Pulumi program that creates the server
- **Cluster services:** created by [ExternalDNS](https://kubernetes-sigs.github.io/external-dns/) from the Kubernetes routes

Each source only changes the records it owns, so all three can write to the same zone.

## Internal DNS

Each site router runs [AdGuard Home](https://adguard.com/en/adguard-home/overview.html) as the resolver for its LAN. It blocks ads and trackers and sends other queries to Quad9 over TLS.

Internal names are below `internal.muehlbachler.io`. A router answers for its own site and forwards queries for another site to that site's router.

Internal cluster services in Vienna are registered by a second ExternalDNS instance. It uses a [webhook provider](https://github.com/muhlba91/external-dns-provider-adguard) written for this homelab, which stores the records as AdGuard Home filter rules.

## References

- [muehlbachler-global-dns](https://github.com/muhlba91/muehlbachler-global-dns): static records
