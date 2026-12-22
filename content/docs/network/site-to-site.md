---
title: Site-to-Site
weight: 2
---

The sites are connected in two layers: [NetBird](https://netbird.io) builds encrypted WireGuard tunnels between the routers, and BGP distributes the routes on top.

## Tunnels

Every site router and Core are NetBird peers. The routers connect to each other directly, so traffic between two sites does not pass through Core.

## Routing

- The routers run FRR and exchange routes with iBGP, using AS201421 at all sites.
- Core is the route reflector: each router has one session to Core and learns the routes of all other sites from it.
- Routes are exchanged as EVPN, and traffic is carried in VXLAN inside the NetBird tunnels. A separate routing table (VRF) carries this traffic, and FRR copies the routes between it and the main table of each router.
- Each cluster has its own private AS number and announces its [ranges](address-plan/cluster-ranges.md) to the site's router with eBGP. Vienna uses AS64551.

The diagram shows the cluster in Vienna as an example.

```mermaid
flowchart TB
  core["Core<br/>route reflector"]
  vie["Vienna router"]
  ovh["OVH router"]
  fra["Hetzner router"]
  k8s["Vienna cluster<br/>AS64551"]

  core ---|iBGP| vie
  core ---|iBGP| ovh
  core ---|iBGP| fra
  vie ---|eBGP| k8s
  vie -.-|traffic| ovh
  ovh -.-|traffic| fra
  fra -.-|traffic| vie
```

## Remote Access

Personal devices join with the NetBird client. Core routes them into the sites.
