---
title: Vienna
weight: 2
---

Vienna is the home site and runs most workloads.

- **Router:** a mini PC with NixOS, backed by a UPS
- **Network:** MikroTik 10G switches, and Wi-Fi access points managed by the Omada Controller
- **Cluster:** one physical node with an NVIDIA GPU, which is shared between applications

The LAN uses the ISP's IPv6 prefix instead of a private one, so devices have public IPv6 addresses without NAT66. The addresses are listed under [Site Ranges](../network/address-plan/site-ranges.md).

The cluster runs the [smart home](../smart-home.md), the [applications](../services/applications.md) and the [monitoring](../platform/monitoring.md).
