---
title: Storage
weight: 2
---

## Volumes

[Rook](https://rook.io) runs a Ceph cluster on the disks of the node and provides block volumes to the applications.

Vienna stores three copies of the data on three disks. This protects against a failed data disk, but not against losing the node: that needs the [Backups](backups.md).

## Databases

Applications get their own database cluster instead of sharing one:

- **PostgreSQL:** managed by [CloudNativePG](https://cloudnative-pg.io)
- **MongoDB:** managed by the Percona Operator for MongoDB
