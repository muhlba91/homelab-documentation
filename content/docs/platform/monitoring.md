---
title: Monitoring
weight: 5
---

Monitoring runs in the cluster in Vienna.

| Task | Software |
| --- | --- |
| Metrics | [VictoriaMetrics](https://victoriametrics.com) |
| Logs | VictoriaLogs, collected with Vector |
| Dashboards | Grafana |
| Status checks | [Gatus](https://gatus.io) |
| Security | Falco for runtime events, Trivy for vulnerabilities |

Metrics and logs cover the cluster, the router and the switches in Vienna. The other sites do not send metrics or logs yet.

## Alerts

Gatus checks the services in Vienna as well as Vault, NetBird and mail on the hosted servers. It sends alerts through ntfy, which runs on the [Mail](../sites/mail.md) server.

[HetrixTools](https://hetrixtools.com) checks the Gatus status page and the public address of Vienna from outside, so an outage of the whole site is noticed as well.
