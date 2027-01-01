---
title: Routing Policy
weight: 3
---

## Announcements

- Only `2001:678:dc0::/48` is announced; an outbound filter drops everything else.
- AS201421 provides no transit: traffic is only forwarded to or from its own prefix.
- On backup sessions, AS201421 is prepended three times, which makes the path less attractive to other networks.

## Accepted Routes

- Only a default route is accepted from peers. Core does not hold a full routing table.
- Default routes from primary sessions get a local preference of 100, and those from backup sessions 50. Outgoing traffic uses a backup session only when no primary one is available.
- Outgoing traffic is spread over up to three primary sessions.
- The exchanges (IXFabric, EVIX) send no default route and only carry incoming traffic. The EVIX sessions are prepended like backup sessions.

## Sites

Routers at the hosted sites learn a default route from Core over the [private network](../network/site-to-site.md) and use it for traffic from their public /56. Core passes this traffic on to the peers.
