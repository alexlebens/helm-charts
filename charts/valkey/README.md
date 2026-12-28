# valkey

![Version: 2.3.0](https://img.shields.io/badge/Version-2.3.0-informational?style=flat-square) ![AppVersion: 9.2.0](https://img.shields.io/badge/AppVersion-9.2.0-informational?style=flat-square)

Valkey chart with preconfigured settings

**Homepage:** <https://gitea.alexlebens.dev/alexlebens/helm-charts/src/branch/main/charts/valkey>

## Maintainers

| Name | Email | URL |
| ---- | ------ | --- |
| alexlebens |  |  |

## Source Code

* <https://gitea.alexlebens.dev/alexlebens/helm-charts>
* <https://github.com/valkey-io/valkey>
* <https://github.com/oliver006/redis_exporter>
* <https://hub.docker.com/r/valkey/valkey>
* <https://github.com/oliver006/redis_exporter/pkgs/container/redis_exporter>
* <https://github.com/valkey-io/valkey-helm>

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://valkey.io/valkey-helm/ | valkey | 1.1.1 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| ha.enabled | bool | `false` | Render the Sentinel password ExternalSecret and generator |
| valkey.haproxy.podAnnotations."match-regex.version-checker.io/haproxy" | string | `"^[0-9]+\\.[0-9]+\\.[0-9]+-alpine$"` |  |
| valkey.haproxy.podDisruptionBudget.enabled | bool | `true` |  |
| valkey.haproxy.podDisruptionBudget.maxUnavailable | int | `1` |  |
| valkey.haproxy.replicas | int | `2` |  |
| valkey.haproxy.resources.requests.cpu | string | `"10m"` |  |
| valkey.haproxy.resources.requests.memory | string | `"20Mi"` |  |
| valkey.haproxy.topologySpreadConstraints[0].labelSelector.matchLabels."app.kubernetes.io/component" | string | `"haproxy"` |  |
| valkey.haproxy.topologySpreadConstraints[0].labelSelector.matchLabels."app.kubernetes.io/name" | string | `"valkey-haproxy"` |  |
| valkey.haproxy.topologySpreadConstraints[0].maxSkew | int | `1` |  |
| valkey.haproxy.topologySpreadConstraints[0].topologyKey | string | `"kubernetes.io/hostname"` |  |
| valkey.haproxy.topologySpreadConstraints[0].whenUnsatisfiable | string | `"DoNotSchedule"` |  |
| valkey.image.registry | string | `"docker.io"` |  |
| valkey.image.repository | string | `"valkey/valkey"` |  |
| valkey.image.tag | string | `"9.2.2@sha256:4f4df4329a2987d49cc51196136f523cbba2f8bd331cca23a7d85ca058e2d28d"` |  |
| valkey.initResources.requests.cpu | string | `"10m"` |  |
| valkey.initResources.requests.memory | string | `"20Mi"` |  |
| valkey.livenessProbe.customProbe.failureThreshold | int | `3` |  |
| valkey.livenessProbe.customProbe.periodSeconds | int | `15` |  |
| valkey.livenessProbe.customProbe.tcpSocket.port | int | `6379` |  |
| valkey.livenessProbe.customProbe.timeoutSeconds | int | `3` |  |
| valkey.metrics.enabled | bool | `true` |  |
| valkey.metrics.exporter.image.registry | string | `"ghcr.io"` |  |
| valkey.metrics.exporter.image.repository | string | `"oliver006/redis_exporter"` |  |
| valkey.metrics.exporter.image.tag | string | `"v1.100.0@sha256:726d1dfe7f19aba7118541081a4991e367f6e6fda012756ab3cea3a3a9852ea9"` |  |
| valkey.metrics.exporter.resources.requests.cpu | string | `"1m"` |  |
| valkey.metrics.exporter.resources.requests.memory | string | `"10M"` |  |
| valkey.metrics.exporter.securityContext.allowPrivilegeEscalation | bool | `false` |  |
| valkey.metrics.exporter.securityContext.capabilities.drop[0] | string | `"ALL"` |  |
| valkey.metrics.exporter.securityContext.readOnlyRootFilesystem | bool | `true` |  |
| valkey.metrics.exporter.securityContext.runAsGroup | int | `65534` |  |
| valkey.metrics.exporter.securityContext.runAsNonRoot | bool | `true` |  |
| valkey.metrics.exporter.securityContext.runAsUser | int | `65534` |  |
| valkey.metrics.exporter.securityContext.seccompProfile.type | string | `"RuntimeDefault"` |  |
| valkey.metrics.prometheusRule.enabled | bool | `true` |  |
| valkey.metrics.prometheusRule.rules[0].alert | string | `"ValkeyDown"` |  |
| valkey.metrics.prometheusRule.rules[0].annotations.description | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} is down."` |  |
| valkey.metrics.prometheusRule.rules[0].annotations.summary | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} down"` |  |
| valkey.metrics.prometheusRule.rules[0].expr | string | `"redis_up{service=\"{{ include \"valkey.fullname\" . }}-metrics\"} == 0\n"` |  |
| valkey.metrics.prometheusRule.rules[0].for | string | `"2m"` |  |
| valkey.metrics.prometheusRule.rules[0].labels.severity | string | `"error"` |  |
| valkey.metrics.prometheusRule.rules[1].alert | string | `"ValkeyMemoryHigh"` |  |
| valkey.metrics.prometheusRule.rules[1].annotations.description | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} is using {{ \"{{ $value }}\" }}% of its available memory.\n"` |  |
| valkey.metrics.prometheusRule.rules[1].annotations.summary | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} is using too much memory"` |  |
| valkey.metrics.prometheusRule.rules[1].expr | string | `"redis_memory_used_bytes{service=\"{{ include \"valkey.fullname\" . }}-metrics\"} * 100\n/\nredis_memory_max_bytes{service=\"{{ include \"valkey.fullname\" . }}-metrics\"}\n> 90 <= 100\n"` |  |
| valkey.metrics.prometheusRule.rules[1].for | string | `"2m"` |  |
| valkey.metrics.prometheusRule.rules[1].labels.severity | string | `"error"` |  |
| valkey.metrics.prometheusRule.rules[2].alert | string | `"ValkeyKeyEviction"` |  |
| valkey.metrics.prometheusRule.rules[2].annotations.description | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} has evicted {{ \"{{ $value }}\" }} keys in the last 5 minutes.\n"` |  |
| valkey.metrics.prometheusRule.rules[2].annotations.summary | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} has evicted keys"` |  |
| valkey.metrics.prometheusRule.rules[2].expr | string | `"increase(redis_evicted_keys_total{service=\"{{ include \"valkey.fullname\" . }}-metrics\"}[5m]) > 0\n"` |  |
| valkey.metrics.prometheusRule.rules[2].for | string | `"1s"` |  |
| valkey.metrics.prometheusRule.rules[2].labels.severity | string | `"error"` |  |
| valkey.metrics.prometheusRule.rules[3].alert | string | `"ValkeyBgSaveFailed"` |  |
| valkey.metrics.prometheusRule.rules[3].annotations.description | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} failed to write its RDB file to disk.\nThis usually indicates storage exhaustion or permission issues, and causes Valkey to stop accepting writes.\n"` |  |
| valkey.metrics.prometheusRule.rules[3].annotations.summary | string | `"Valkey instance {{ \"{{ $labels.instance }}\" }} background save failed"` |  |
| valkey.metrics.prometheusRule.rules[3].expr | string | `"redis_rdb_last_bgsave_status{service=\"{{ include \"valkey.fullname\" . }}-metrics\"} == 0\n"` |  |
| valkey.metrics.prometheusRule.rules[3].for | string | `"5m"` |  |
| valkey.metrics.prometheusRule.rules[3].labels.severity | string | `"critical"` |  |
| valkey.metrics.serviceMonitor.enabled | bool | `true` |  |
| valkey.nameOverride | string | `""` |  |
| valkey.nodeSelector."node-role.kubernetes.io/control-plane" | string | `""` |  |
| valkey.persistence.accessModes[0] | string | `"ReadWriteOnce"` |  |
| valkey.persistence.enabled | bool | `true` |  |
| valkey.persistence.keepOnUninstall | bool | `false` |  |
| valkey.persistence.size | string | `"1Gi"` |  |
| valkey.persistence.storageClass | string | `"local-storage"` |  |
| valkey.readinessProbe.customProbe.failureThreshold | int | `3` |  |
| valkey.readinessProbe.customProbe.periodSeconds | int | `10` |  |
| valkey.readinessProbe.customProbe.tcpSocket.port | int | `6379` |  |
| valkey.readinessProbe.customProbe.timeoutSeconds | int | `3` |  |
| valkey.replica.enabled | bool | `true` |  |
| valkey.replica.replicas | int | `2` |  |
| valkey.resources.requests.cpu | string | `"10m"` |  |
| valkey.resources.requests.memory | string | `"30Mi"` |  |
| valkey.sentinel.existingSecret | string | `"{{ .Release.Name }}-valkey-sentinel"` |  |
| valkey.sentinel.passwordKey | string | `"sentinel"` |  |
| valkey.sentinel.podDisruptionBudget.enabled | bool | `true` |  |
| valkey.sentinel.podDisruptionBudget.maxUnavailable | int | `1` |  |
| valkey.sentinel.preStopFailover | bool | `true` |  |
| valkey.sentinel.quorum | int | `2` |  |
| valkey.sentinel.resources.requests.cpu | string | `"10m"` |  |
| valkey.sentinel.resources.requests.memory | string | `"20Mi"` |  |
| valkey.sentinel.topologySpreadConstraints[0].labelSelector.matchLabels."app.kubernetes.io/component" | string | `"sentinel"` |  |
| valkey.sentinel.topologySpreadConstraints[0].labelSelector.matchLabels."app.kubernetes.io/name" | string | `"valkey-sentinel"` |  |
| valkey.sentinel.topologySpreadConstraints[0].maxSkew | int | `1` |  |
| valkey.sentinel.topologySpreadConstraints[0].topologyKey | string | `"kubernetes.io/hostname"` |  |
| valkey.sentinel.topologySpreadConstraints[0].whenUnsatisfiable | string | `"DoNotSchedule"` |  |
| valkey.startupProbe.customProbe.failureThreshold | int | `6` |  |
| valkey.startupProbe.customProbe.periodSeconds | int | `10` |  |
| valkey.startupProbe.customProbe.tcpSocket.port | int | `6379` |  |
| valkey.startupProbe.customProbe.timeoutSeconds | int | `3` |  |
| valkey.tolerations[0].effect | string | `"PreferNoSchedule"` |  |
| valkey.tolerations[0].key | string | `"node-role.kubernetes.io/control-plane"` |  |
| valkey.tolerations[0].operator | string | `"Exists"` |  |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.16.1](https://github.com/norwoodj/helm-docs/releases/v1.16.1)
