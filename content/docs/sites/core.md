---
title: Core
weight: 5
---

Core is a Hetzner Cloud server in Falkenstein. It connects the other sites and provides what they need to start: secrets, VPN access and routes.

- [Vault and NetBird](../services/core-services.md)
- Route reflector for the [private network between the sites](../network/site-to-site.md)
- Border router of [AS201421](../as201421/_index.md)

All of this runs in containers on Ubuntu.

Core is a single point of failure for the routes between the sites, remote access, public routing and secret updates. Each site continues to work locally, and workloads keep the secrets they already have.

## References

- [muehlbachler-core-infrastructure](https://github.com/muhlba91/muehlbachler-core-infrastructure): server, Vault, NetBird and BGP
