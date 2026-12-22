---
title: Cluster Ranges
weight: 3
---

Every cluster has its own ranges, so pods and services of all sites can be routed without overlap.

| Site | Pods | Services | Load Balancers |
| --- | --- | --- | --- |
| Vienna | `10.101.0.0/16` | `10.105.0.0/16` | `10.111.0.0/16` |
| Hetzner Frankfurt | `10.102.0.0/16` | `10.106.0.0/16` | `10.112.0.0/16` |
| OVH Beauharnois (planned) | `10.103.0.0/16` | `10.107.0.0/16` | `10.113.0.0/16` |

The test cluster at Hetzner Frankfurt already uses its ranges, and the new cluster keeps them.

IPv6 ranges come from a private /48 per site.

A cluster has two kinds of load balancer addresses:

- **Routed:** the ranges above, announced to the site's router via BGP.
- **In the LAN:** the load balancer range of the [Host Ranges](host-ranges.md), announced on the local network. Devices in the LAN reach them without a route.

Kubernetes also requires a cluster CIDR, which comes from `10.244` to `10.249`. Pods do not use it: Cilium assigns their addresses from the pod ranges above.
