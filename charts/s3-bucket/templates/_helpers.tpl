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
Return the S3 tier letter (defaults to "b")
*/}}
{{- define "s3Bucket.tier" -}}
  {{- . | default "b" -}}
{{- end }}

{{/*
Determine primary bucket credentials path (/s3/<tier>/keys/<bucketName>)
*/}}
{{- define "s3Bucket.keysPath" -}}
  {{- printf "/s3/%s/keys/%s" (include "s3Bucket.tier" .Values.target) (include "s3Bucket.name" .) -}}
{{- end }}

{{/*
Determine primary service discovery config path (/s3/<tier>/config)
*/}}
{{- define "s3Bucket.configPath" -}}
  {{- printf "/s3/%s/config" (include "s3Bucket.tier" .Values.target) -}}
{{- end }}

{{/*
Determine backup bucket credentials path (/s3/<tier>/keys/<bucketName>)
*/}}
{{- define "s3Bucket.backupKeysPath" -}}
  {{- $tier := index . 0 -}}
  {{- $root := index . 1 -}}
  {{- printf "/s3/%s/keys/%s" (include "s3Bucket.tier" $tier) (include "s3Bucket.name" $root) -}}
{{- end }}

{{/*
Determine backup service discovery config path (/s3/<tier>/config)
*/}}
{{- define "s3Bucket.backupConfigPath" -}}
  {{- printf "/s3/%s/config" (include "s3Bucket.tier" .) -}}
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
