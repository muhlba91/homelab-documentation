---
title: Peers
weight: 2
---

All sessions are IPv6 only and end at [Core](../sites/core.md). They run over GRE tunnels, or GRETAP where the peer provides a shared exchange network.

| Peer | AS Number | Location | Type | Preference |
| --- | --- | --- | --- | --- |
| Route64 | [AS212895](https://bgp.tools/as/212895) | Frankfurt, DE | Transit | Primary |
| FreeTransit | [AS41051](https://bgp.tools/as/41051) | Frankfurt, DE | Transit | Primary |
| AS214205 | [AS214205](https://bgp.tools/as/214205) | Frankfurt, DE | Transit | Primary |
| AS214205 | AS214205 | Amsterdam, NL | Transit | Backup |
| BGP43 | [AS197324](https://bgp.tools/as/197324) | Amsterdam, NL | Transit | Backup |
| BGP.Exchange | [AS24381](https://bgp.tools/as/24381) | Frankfurt, DE | Exchange, route servers | Primary |
| EVIX | [AS209762](https://bgp.tools/as/209762) | Amsterdam, NL | Exchange, route server | Backup |
| EVIX | [AS137933](https://bgp.tools/as/137933) | Fremont, US | Exchange, route server | Backup |

[Routing Policy](routing-policy.md) explains the preference. For a new session, see the contact details on [PeeringDB](https://www.peeringdb.com/net/31758).
