---
title: Standard Site Design
weight: 1
---

A standard site has a [NixOS](https://nixos.org) router and a single-node Kubernetes cluster. The clusters at the hosted sites are planned, see [Current State](../overview.md#current-state).

All routers are built from the same configuration; a site only sets its differences, such as addresses and hardware.

## Router

| Task | Software |
| --- | --- |
| Firewall and NAT | nftables |
| DNS with ad blocking | AdGuard Home |
| DHCP | Kea |
| IPv6 router advertisements | radvd |
| Time | chrony |
| Routing | FRR |
| Intrusion detection | CrowdSec |
| Link to other sites | NetBird |

## Hosted Sites

On a dedicated server, one NixOS installation is both router and VM host:

- Two disks form a ZFS mirror and both can boot the server.
- The physical network port is the WAN side with the provider's static address.
- The LAN is a bridge inside the server. Virtual machines attach to it and use the host as their router.
- Virtual machines run on QEMU and are managed through libvirt.
- The Kubernetes node is one of these virtual machines.

At home, the router and the Kubernetes node are separate machines.

## Addresses

- **IPv4:** every site uses the same [host ranges](../network/address-plan/host-ranges.md) inside its own /16.
- **Private IPv6:** hosted sites use a private /48 on the LAN and translate it to the server's public address (NAT66).
- **Public IPv6:** every router holds a /56 of the homelab's own prefix, see [Prefix Plan](../as201421/prefix-plan.md).

## References

- [homelab-router-infrastructure](https://github.com/muhlba91/homelab-router-infrastructure): router configuration for all sites
