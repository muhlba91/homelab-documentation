---
title: Prefix Plan
weight: 1
---

`2001:678:dc0::/48` is split at hex digits, so the site and purpose can be read from an address: `2001:678:dc0:SSPN::`.

| Part | Meaning | Prefix Length | Available |
| --- | --- | --- | --- |
| `SS` | Site | /56 | 256 per /48 |
| `P` | Purpose | /60 | 16 per site |
| `N` | Subnet | /64 | 16 per purpose |

## Sites

| `SS` | Site | Prefix |
| --- | --- | --- |
| `00` | Core | `2001:678:dc0::/56` |
| `01` | Vienna | `2001:678:dc0:100::/56` |
| `02` | OVH Beauharnois | `2001:678:dc0:200::/56` |
| `03` | Hetzner Frankfurt | `2001:678:dc0:300::/56` |

The router of a site uses the first address of its prefix, for example `2001:678:dc0:100::1` in Vienna. VPN clients reach the sites from `2001:678:dc0:ff::1` at Core.

## Purposes

New subnets are taken from this layout:

| `P` | Purpose | Used For |
| --- | --- | --- |
| `0` | Infrastructure | Routers, switches and management |
| `1` | Servers | Hypervisors, Kubernetes nodes and containers |
| `2` | Trusted | Devices with more trust than the other groups |
| `C` | Sandbox | Tests and labs |
| `D` | Internal services | Services for the private network |
| `E` | Public services | Services reachable from the internet |
| `F` | VPN and special addresses | VPN clients and single addresses with a special role |

## Subnets

| `PN` | Subnet |
| --- | --- |
| `00` | Management |
| `10` | Hypervisors |
| `11` | Kubernetes nodes |
| `12` | Containers and pods |
| `D0` | Internal: network |
| `D1` | Internal: storage |
| `D2` | Internal: ingress and proxies |
| `D3` | Internal: IoT |
| `DE` | Internal: applications |
| `DF` | Internal: sandbox |
| `E0` | Public: network |
| `E1` | Public: ingress and proxies |
| `EE` | Public: applications |
| `EF` | Public: sandbox |
| `FF` | VPN clients |
