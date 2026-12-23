---
title: Site Ranges
weight: 1
---

A standard site owns a block of ten /16 ranges, and its LAN is the first one. A new hosted site takes the block marked as next.

## IPv4 Blocks

| Block | Purpose |
| --- | --- |
| `10.0` to `10.9` | Vienna |
| `10.10` to `10.19` | Spare |
| `10.20` to `10.29` | Cloud servers (Core and Mail) |
| `10.30` to `10.39` | Next hosted site |
| `10.40` to `10.49` | Hetzner Frankfurt |
| `10.50` to `10.59` | OVH Beauharnois |
| `10.60` to `10.69` | Lab |
| `10.70` to `10.99` | Spare |
| `10.100` to `10.149` | Spare (the Hetzner Frankfurt LAN until its rebuild) |
| `10.150` to `10.199` | [Cluster ranges](cluster-ranges.md) |
| `10.244` to `10.249` | Kubernetes cluster CIDRs |
| `10.250` to `10.255` | VPN |

## Site Networks

| Site | IPv4 | IPv6 |
| --- | --- | --- |
| Vienna | `10.0.0.0/16` | `2a01:aea0:dd3:25a::/64` (assigned by the ISP) |
| Hetzner Frankfurt ([planned](../../sites/hetzner-frankfurt.md#planned-rebuild)) | `10.40.0.0/16` | `fdd7:6a30:72a4::/48` |
| OVH Beauharnois | `10.50.0.0/16` | `fd9a:7707:457d::/48` |
| Core | `10.21.0.0/16` | None |
| Mail | `10.20.0.0/16` | None |
| VPN | `10.253.0.0/16` | Assigned by NetBird |
