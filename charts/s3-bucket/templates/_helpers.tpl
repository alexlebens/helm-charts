{{/*
Generate the bucket name
*/}}
{{- define "s3Bucket.name" -}}
  {{- if .Values.bucketName }}
    {{- .Values.bucketName | trunc 63 | trimSuffix "-" -}}
  {{- else }}
    {{- printf "%s" .Release.Name | trunc 63 | trimSuffix "-" -}}
  {{- end }}
{{- end }}

{{/*
Generate the external secret name
*/}}
{{- define "s3Bucket.secretName" -}}
  {{- printf "%s-secret" (include "s3Bucket.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Generate the backup external secret name
*/}}
{{- define "s3Bucket.backupSecretName" -}}
  {{- printf "%s-backup" (include "s3Bucket.secretName" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Generate the cron job name
*/}}
{{- define "s3Bucket.cronJobName" -}}
  {{- printf "%s-backup" (include "s3Bucket.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Normalize target identifier to single-letter S3 tier (a, b, c, d)
*/}}
{{- define "s3Bucket.tier" -}}
  {{- $t := . | default "b" -}}
  {{- if or (eq $t "a") (eq $t "a_ps02sn") (eq $t "synology-a") (eq $t "synology_a") -}}
    {{- "a" -}}
  {{- else if or (eq $t "b") (eq $t "b_cl01tl") (eq $t "cluster_b") (eq $t "cluster-b") (eq $t "garage-b") (eq $t "garage_b") (eq $t "b_garage_b") -}}
    {{- "b" -}}
  {{- else if or (eq $t "c") (eq $t "c_ps10rp") -}}
    {{- "c" -}}
  {{- else if or (eq $t "d") (eq $t "d_cs01bb") (eq $t "backblaze") -}}
    {{- "d" -}}
  {{- else -}}
    {{- $t -}}
  {{- end -}}
{{- end }}

{{/*
Determine primary external secret keys path prefix (/s3/<tier>/keys)
*/}}
{{- define "s3Bucket.secretPathPrefix" -}}
  {{- if and .Values.externalSecret .Values.externalSecret.secretPathPrefix -}}
    {{- .Values.externalSecret.secretPathPrefix | trimSuffix "/" -}}
  {{- else -}}
    {{- printf "/s3/%s/keys" (include "s3Bucket.tier" .Values.target) -}}
  {{- end -}}
{{- end }}

{{/*
Determine primary config path for tier service discovery (/s3/<tier>/config)
*/}}
{{- define "s3Bucket.configPath" -}}
  {{- if and .Values.externalSecret .Values.externalSecret.configPath -}}
    {{- .Values.externalSecret.configPath | trimSuffix "/" -}}
  {{- else -}}
    {{- printf "/s3/%s/config" (include "s3Bucket.tier" .Values.target) -}}
  {{- end -}}
{{- end }}

{{/*
Determine backup external secret keys path prefix (/s3/<tier>/keys)
*/}}
{{- define "s3Bucket.backupSecretPathPrefix" -}}
  {{- $backupKey := index . 0 -}}
  {{- $backupConfig := index . 1 -}}
  {{- if and $backupConfig.externalSecret $backupConfig.externalSecret.secretPathPrefix -}}
    {{- $backupConfig.externalSecret.secretPathPrefix | trimSuffix "/" -}}
  {{- else -}}
    {{- printf "/s3/%s/keys" (include "s3Bucket.tier" $backupKey) -}}
  {{- end -}}
{{- end }}

{{/*
Determine backup config path for tier service discovery (/s3/<tier>/config)
*/}}
{{- define "s3Bucket.backupConfigPath" -}}
  {{- $backupKey := index . 0 -}}
  {{- $backupConfig := index . 1 -}}
  {{- if and $backupConfig.externalSecret $backupConfig.externalSecret.configPath -}}
    {{- $backupConfig.externalSecret.configPath | trimSuffix "/" -}}
  {{- else -}}
    {{- printf "/s3/%s/config" (include "s3Bucket.tier" $backupKey) -}}
  {{- end -}}
{{- end }}

{{/*
Sanitize string for RFC 1123 DNS subdomain (replace underscores with hyphens)
*/}}
{{- define "s3Bucket.sanitize" -}}
  {{- . | replace "_" "-" | lower | trunc 63 | trimSuffix "-" -}}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "s3Bucket.chart" -}}
  {{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "s3Bucket.labels" -}}
helm.sh/chart: {{ include "s3Bucket.chart" . }}
{{ include "s3Bucket.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "s3Bucket.selectorLabels" -}}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/part-of: {{ .Release.Name }}
{{- end }}
