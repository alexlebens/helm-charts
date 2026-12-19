# s3-bucket

![Version: 1.0.1](https://img.shields.io/badge/Version-1.0.1-informational?style=flat-square) ![AppVersion: v1.76.1](https://img.shields.io/badge/AppVersion-v1.76.1-informational?style=flat-square)

Unified S3 Bucket subchart with ExternalSecret and Rclone backups

**Homepage:** <https://gitea.alexlebens.dev/alexlebens/helm-charts/src/branch/main/charts/s3-bucket>

## Maintainers

| Name | Email | URL |
| ---- | ------ | --- |
| alexlebens |  |  |

## Source Code

* <https://gitea.alexlebens.dev/alexlebens/helm-charts>
* <https://github.com/rclone/rclone>
* <https://hub.docker.com/r/rclone/rclone>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| additionalLabels | object | `{}` | Add additional labels |
| backupConfig | object | `{"image":{"repository":"rclone/rclone","tag":"1.76.1@sha256:62dae32d3bf7a5d665b6bdb184ae8a154f94a4ef3481de0172d9f25768166134"},"immediate":false,"ntfy":{"enabled":true,"externalSecret":{"enabled":true,"storeName":"openbao","tokenPath":"/cl01tl/ntfy/users/cl01tl","tokenProperty":"token","topicPath":"/cl01tl/ntfy/topics","topicProperty":"rclone","urlPath":"/cl01tl/ntfy/config","urlProperty":"internal-endpoint"}},"podSecurityContext":{"runAsGroup":1000,"runAsNonRoot":true,"runAsUser":1000,"seccompProfile":{"type":"RuntimeDefault"}},"resources":{"limits":{"memory":"512Mi"},"requests":{"cpu":"100m","memory":"128Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}}` | Rclone Backup Configuration |
| backupConfig.image | object | `{"repository":"rclone/rclone","tag":"1.76.1@sha256:62dae32d3bf7a5d665b6bdb184ae8a154f94a4ef3481de0172d9f25768166134"}` | Default image for all backup jobs |
| backupConfig.immediate | bool | `false` | Run an immediate backup Job on install/upgrade for enabled backup targets |
| backupConfig.ntfy | object | `{"enabled":true,"externalSecret":{"enabled":true,"storeName":"openbao","tokenPath":"/cl01tl/ntfy/users/cl01tl","tokenProperty":"token","topicPath":"/cl01tl/ntfy/topics","topicProperty":"rclone","urlPath":"/cl01tl/ntfy/config","urlProperty":"internal-endpoint"}}` | Ntfy notifications for backup/prune results |
| backupConfig.podSecurityContext | object | `{"runAsGroup":1000,"runAsNonRoot":true,"runAsUser":1000,"seccompProfile":{"type":"RuntimeDefault"}}` | Security context for CronJob pods |
| backupConfig.resources | object | `{"limits":{"memory":"512Mi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | Resource requests and limits for CronJob containers |
| backupConfig.securityContext | object | `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}` | Security context for CronJob containers |
| backups | object | `{"a":{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 3 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}},"b":{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 1 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}},"c":{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 4 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}},"d":{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 2 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}}}` | Backup replication targets keyed by single-letter tier ("a", "b", "c", "d") |
| backups.a | object | `{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 3 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}}` | Tier A: On-prem Synology NAS replication (ps02sn) |
| backups.a.exclude | list | `[]` | Rclone --exclude patterns (e.g. ["wals/**"] to skip WAL files) |
| backups.a.latestOnly | bool | `false` | Copy only the most recent completed Barman base backup (*/base/<timestamp>/) per cluster prefix |
| backups.a.maxAge | string | `""` | Maximum age of source files to include in sync/copy (rclone --max-age, e.g. "36h") |
| backups.a.mode | string | `"sync"` | Rclone operation mode: "sync" (mirror source, delete from dest) or "copy" (additive only, never deletes) |
| backups.b | object | `{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 1 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}}` | Tier B: On-prem cluster replication (cl01tl) |
| backups.b.exclude | list | `[]` | Rclone --exclude patterns (e.g. ["wals/**"] to skip WAL files) |
| backups.b.latestOnly | bool | `false` | Copy only the most recent completed Barman base backup (*/base/<timestamp>/) per cluster prefix |
| backups.b.maxAge | string | `""` | Maximum age of source files to include in sync/copy (rclone --max-age, e.g. "36h") |
| backups.b.mode | string | `"sync"` | Rclone operation mode: "sync" (mirror source, delete from dest) or "copy" (additive only, never deletes) |
| backups.c | object | `{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 4 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}}` | Tier C: On-prem Raspberry Pi replication (ps10rp) |
| backups.c.exclude | list | `[]` | Rclone --exclude patterns (e.g. ["wals/**"] to skip WAL files) |
| backups.c.latestOnly | bool | `false` | Copy only the most recent completed Barman base backup (*/base/<timestamp>/) per cluster prefix |
| backups.c.maxAge | string | `""` | Maximum age of source files to include in sync/copy (rclone --max-age, e.g. "36h") |
| backups.c.mode | string | `"sync"` | Rclone operation mode: "sync" (mirror source, delete from dest) or "copy" (additive only, never deletes) |
| backups.d | object | `{"cronJob":{"activeDeadlineSeconds":3600,"backoffLimit":3,"failedJobsHistoryLimit":3,"schedule":"0 2 * * *","successfulJobsHistoryLimit":1,"suspend":false,"timeZone":"America/Chicago"},"destination":{"bucketName":"","providerType":"Other"},"enabled":false,"exclude":[],"externalSecret":{"enabled":true,"storeName":"openbao"},"immediate":false,"latestOnly":false,"maxAge":"","mode":"sync","prune":{"ageToPrune":"90d","enabled":false}}` | Tier D: Cloud DR replication (Backblaze B2 cs01bb) |
| backups.d.exclude | list | `[]` | Rclone --exclude patterns (e.g. ["wals/**"] to skip WAL files) |
| backups.d.latestOnly | bool | `false` | Copy only the most recent completed Barman base backup (*/base/<timestamp>/) per cluster prefix |
| backups.d.maxAge | string | `""` | Maximum age of source files to include in sync/copy (rclone --max-age, e.g. "36h") |
| backups.d.mode | string | `"sync"` | Rclone operation mode: "sync" (mirror source, delete from dest) or "copy" (additive only, never deletes) |
| bucketName | string | `""` | The name of the bucket to create (defaults to .Release.Name) |
| cors | object | `{"allowedHeaders":["*"],"allowedMethods":["GET","HEAD"],"allowedOrigins":["*"],"enabled":false,"exposeHeaders":["ETag"],"maxAgeSeconds":3600}` | CORS Configuration (provisioned via OpenTofu) |
| externalSecret | object | `{"enabled":true,"storeName":"openbao"}` | ExternalSecret configuration to fetch bucket credentials (/s3/<tier>/keys/<bucketName>) and tier config (/s3/<tier>/config) from OpenBao |
| target | string | `"b"` | Primary target tier ("a", "b", "c", "d"): - "a": Heavy data stores & bulk backups on Synology NAS (ps02sn) - "b": Low-latency lightweight app assets on Talos K8s cluster (cl01tl) - "c": Secondary on-prem storage on Raspberry Pi (ps10rp) - "d": Offsite cloud DR replication on Backblaze B2 (cs01bb) |
| website | object | `{"enabled":false,"errorDocument":"error.html","indexDocument":"index.html"}` | Bucket Website (provisioned via OpenTofu) |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.16.1](https://github.com/norwoodj/helm-docs/releases/v1.16.1)
