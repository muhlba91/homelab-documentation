---
title: Cluster Ranges
weight: 3
---

Every cluster has its own ranges, so pods and services of all sites can be routed without overlap.

## IPv4

Each cluster has an ID and owns one /16 block, `10.(150+ID).0.0/16`. Vienna has ID 0, and the IDs follow the importance of the cluster. The blocks `10.150` to `10.174` cover 25 clusters.

| Cluster | ID | Block |
| --- | --- | --- |
| Vienna | 0 | `10.150.0.0/16` |
| Hetzner Frankfurt | 1 | `10.151.0.0/16` |
| OVH Beauharnois (planned) | 2 | `10.152.0.0/16` |

Every block has the same layout. `X` is `150+ID`:

| Range | Location | Size |
| --- | --- | --- |
| Pods | `10.X.0.0/17` | 64 nodes with a /23 each |
| Services | `10.X.128.0/19` | 8,190 addresses |
| Load balancers (routed) | `10.X.160.0/19` | 8,190 addresses |
| Spare | `10.X.192.0/18` | a second pod range or more load balancers |

Cilium gives every node a /23 of the pod range, which holds 510 pods against a limit of 250 pods per node. A second entry in Cilium's pool list adds the spare /18 to the pod range, so the range grows without renumbering.

Addresses that must not change are pinned in the last /24 of the load balancer range, `10.X.191.0/24`. Cilium hands out the other addresses from the start of the range.

The Hetzner Frankfurt test cluster keeps its old ranges until its rebuild.

## IPv6

IPv6 ranges come from a private /48 per site. The first cluster of a site uses:

| Range | Location |
| --- | --- |
| Pods | `<prefix>:101::/96` |
| Services | `<prefix>:102::/108` |
| Load balancers (routed) | `<prefix>:103::/64` |
| Cluster CIDR | `<prefix>:1000::/56` |

A /108 is the largest service range Kubernetes accepts for IPv6. Each node gets a /112 of the pod range. Cilium allows at most 16 bits between the pool and the per-node size, so the pool is a /96. A second cluster at the same site would use `:201`, `:202`, `:203` and `:2000`.

| Site | Private /48 |
| --- | --- |
| Vienna | `fdb9:4fc:8c6d::/48` |
| Hetzner Frankfurt | `fdd7:6a30:72a4::/48` |
| OVH Beauharnois | `fd9a:7707:457d::/48` |

The LAN in Vienna uses the ISP's prefix, so its private /48 holds only the cluster ranges.

## Load Balancer Addresses

A cluster has two kinds of load balancer addresses:

- **Routed:** the ranges above, announced to the site's router via BGP.
- **In the LAN:** the load balancer range of the [Host Ranges](host-ranges.md), announced on the local network. Devices in the LAN reach them without a route.

## Cluster CIDR

Kubernetes also requires a cluster CIDR, which comes from `10.244` to `10.249`: Vienna uses `10.244.0.0/16` and Hetzner Frankfurt `10.245.0.0/16`. Pods do not use it: Cilium assigns their addresses from the pod ranges above.
