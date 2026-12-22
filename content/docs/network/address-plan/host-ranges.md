---
title: Host Ranges
weight: 2
---

The last two parts of an IPv4 address mean the same at every standard site. For example, the router is `10.0.0.1` in Vienna and `10.50.0.1` at OVH.

| Host Part | Use |
| --- | --- |
| `.0.1` | Router |
| `.10.x` to `.19.x` | Switches |
| `.20.x` to `.29.x` | Wi-Fi access points |
| `.50.x` | Kubernetes nodes |
| `.60.x` | Development machines |
| `.70.1` to `.79.255` | Kubernetes load balancers in the LAN |
| `.100.x` to `.139.x` | Smart home and IoT |
| `.150.1` to `.199.255` | DHCP |

Hosted sites have no switches, access points or smart home devices, so those ranges stay empty there.
