---
title: Hetzner Frankfurt
weight: 4
---

Hetzner Frankfurt is a dedicated server that hosts the development machine and a Kubernetes cluster.

## Planned Rebuild

The server still runs Proxmox VE with the router as a virtual machine. It will be reinstalled to follow the [Standard Site Design](standard-site-design.md), like [OVH Beauharnois](ovh-beauharnois.md):

| Part | Today | After the rebuild |
| --- | --- | --- |
| Host | Proxmox VE | NixOS |
| Router | Virtual machine | The host itself |
| LAN IPv4 | `10.100.0.0/16` | `10.40.0.0/16` |
| LAN IPv6 | Provider prefix | Private /48 with NAT66 |
| Cluster | Talos Linux test cluster | Flatcar cluster with a few site-specific workloads |

## Development Machine

A NixOS virtual machine provides remote development environments with [Coder](https://coder.com). The web interface is published through the cluster in Vienna, so it depends on that site.

## References

- [homelab-dev-infrastructure](https://github.com/muhlba91/homelab-dev-infrastructure): development machine
