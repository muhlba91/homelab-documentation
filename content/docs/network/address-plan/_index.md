---
title: Address Plan
weight: 1
---

The plan has three levels:

- [Site Ranges](site-ranges.md): which block belongs to which site
- [Host Ranges](host-ranges.md): what goes where inside a site's LAN
- [Cluster Ranges](cluster-ranges.md): pods, services and load balancers

IPv4 uses `10.0.0.0/8`. For IPv6, LANs use a private prefix or the ISP's prefix, and public services can use the homelab's [own prefix](../../as201421/prefix-plan.md).
