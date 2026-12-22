---
title: Backups
weight: 4
---

Backups are stored on Scaleway Object Storage in Paris, outside of all sites.

| Data | Method | Schedule |
| --- | --- | --- |
| PostgreSQL in the cluster | CloudNativePG with Barman | Continuous, plus daily base backup |
| MongoDB in the cluster | Percona Backup for MongoDB | Daily |
| Application volumes | [Velero](https://velero.io) file-system backup | Daily |
| Home Assistant, Z-Wave and MQTT bridge state | Own backup jobs | Daily |
| NetBird on Core | Database dump | Daily |
| Mailcow and SimpleLogin | Mailcow backup, database dump | Daily |
| ntfy | Copy of its data | Daily |
| Coder database on the development machine | [restic](https://restic.net) | Daily |

Volumes that can be rebuilt are not backed up, for example metrics, logs and AI models.

Vault is not part of these jobs, see [Core Services](../services/core-services.md#vault) for its storage.

Servers, routers and clusters are not backed up. They are recreated from Git and the Pulumi state, see [How It's Managed](../how-its-managed.md).

## References

- [Restore runbook](https://github.com/muhlba91/homelab-home-cluster-applications/blob/main/docs/restore.md) for the clusters
