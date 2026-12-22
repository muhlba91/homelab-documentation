---
title: AS201421
weight: 4
---

AS201421 is the homelab's own autonomous system. It announces one IPv6 prefix and no IPv4.

| Property | Value |
| --- | --- |
| AS number | AS201421 |
| Prefix | `2001:678:dc0::/48` |
| AS set | `AS201421:AS-CORE` |
| RPKI | Valid route origin authorization for the /48 |
| Peering policy | Open, see [PeeringDB](https://www.peeringdb.com/net/31758) |
| Region | RIPE NCC |

The prefix is announced from one place, the [Core](../sites/core.md) server. If Core is down, the prefix is not reachable. Announcing it from more sites is planned.

{{< cards >}}
  {{< card link="prefix-plan" title="Prefix Plan" icon="table" >}}
  {{< card link="peers" title="Peers" icon="users" >}}
  {{< card link="routing-policy" title="Routing Policy" icon="adjustments" >}}
{{< /cards >}}

## References

- [RIPE Database entry](https://apps.db.ripe.net/db-web-ui/lookup?source=ripe&key=AS201421&type=aut-num)
- [Current visibility on RIPEstat](https://stat.ripe.net/AS201421)
