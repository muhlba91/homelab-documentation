---
title: Kubernetes
weight: 1
---

Each standard site gets one cluster with a single node: a physical machine in Vienna, a virtual machine at the hosted sites. [Current State](../overview.md#current-state) shows which clusters exist.

A cluster is not highly available; a node restart stops its workloads.

## Operating System

Nodes run [Flatcar Container Linux](https://www.flatcar.org) with [k3s](https://k3s.io):

- The node is described in one Butane file and configured on first boot. Nothing is configured by hand.
- Flatcar updates itself and restarts in a nightly window.
- k3s versions are pinned in Git and applied by the system-upgrade-controller.

## Networking

[Cilium](https://cilium.io) provides the pod network with IPv4 and IPv6, replaces kube-proxy and announces the [cluster ranges](../network/address-plan/cluster-ranges.md) to the site's router.

HTTP traffic enters through [kgateway](https://kgateway.dev), an implementation of the Kubernetes Gateway API. Each cluster has two gateways:

- **Internal:** reachable from the private network
- **External:** reachable from the internet

cert-manager gets the certificates from Let's Encrypt with DNS validation, so internal services have valid certificates too.

## Deployment

[Flux](https://fluxcd.io) applies the applications repository to the clusters. Components are deployed in order, and each group waits for the one before it:

1. Infrastructure: network, storage, certificates and secrets
1. Core: database operators, backups, monitoring and security scans
1. Applications and smart home

Shared components are defined once and adjusted per site.

## References

- [homelab-kubernetes-home-infrastructure](https://github.com/muhlba91/homelab-kubernetes-home-infrastructure): nodes, k3s, Cilium and the Flux bootstrap
- [homelab-home-cluster-applications](https://github.com/muhlba91/homelab-home-cluster-applications): everything deployed by Flux
