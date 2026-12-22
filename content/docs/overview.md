---
title: Overview
weight: 1
---

The homelab spans a home site in Vienna, two dedicated servers and two cloud servers.

Personal services and the smart home run in Vienna. The cloud servers provide mail, secrets, VPN access and public routing.

## Site Map

```mermaid
flowchart TB
  internet((Internet))
  core["Core<br/>Vault, NetBird, BGP"]
  mail["Mail"]
  vie["Vienna"]
  ovh["OVH Beauharnois"]
  fra["Hetzner Frankfurt"]

  internet <-->|AS201421| core
  internet <--> mail
  core <-->|private network| vie
  core <-->|private network| ovh
  core <-->|private network| fra
```

Traffic between Vienna, OVH and Hetzner Frankfurt flows directly and not through Core, see [Site-to-Site](network/site-to-site.md).

## Current State

This documentation describes the target design. These parts are not finished:

| Part | Target | Today |
| --- | --- | --- |
| [Hetzner Frankfurt](sites/hetzner-frankfurt.md#planned-rebuild) | Standard Site Design | Older setup, to be rebuilt |
| OVH cluster | Flatcar with k3s | Not built |

## Design Principles

- **One design per site:** a site with its own router follows the [Standard Site Design](sites/standard-site-design.md), so hosts, ranges and tools are the same everywhere.
- **Everything as code:** servers, routers, clusters and DNS are defined in public Git repositories, see [How It's Managed](how-its-managed.md).
- **Sites work alone:** each standard site has its own router, DNS and DHCP. Losing the link to another site does not stop the local network.
- **Data leaves the site:** backups go to object storage at a different provider, see [Backups](platform/backups.md).
