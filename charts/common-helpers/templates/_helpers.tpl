{{/*
Common labels
*/}}
{{- define "custom.labels" -}}
{{ include "custom.selectorLabels" $ }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "custom.selectorLabels" -}}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/part-of: {{ .Release.Name }}
{{- end }}

{{/*
Cluster name
*/}}
{{- define "custom.cluster" -}}
{{ ((.Values.global).cluster) | default "cl01tl" }}
{{- end -}}

{{/*
Domain
*/}}
{{- define "custom.domain" -}}
{{ ((.Values.global).domain) | default ".alexlebens.dev" }}
{{- end -}}
{{- define "custom.tailscaleDomain" -}}
{{ ((.Values.global).tailscaleDomain) | default ".boreal-beaufort.ts.net" }}
{{- end -}}

{{/*
Default Hostname
*/}}
{{- define "custom.defaultHostname" -}}
{{ .Release.Name }}{{ include "custom.domain" . }}
{{- end -}}

{{/*
Secrets
*/}}
{{- define "custom.defaultOidcSecret" -}}
{{ .Release.Name }}-oidc-secret
{{- end -}}
{{- define "custom.defaultOauthProxySecret" -}}
{{ .Release.Name }}-oauth-proxy
{{- end -}}

{{/*
Icon url
*/}}
{{- define "custom.iconUrl" -}}
{{ ((.Values.global).iconUrl) | default "https://cdn.jsdelivr.net/gh/selfhst/icons/webp/" }}
{{- end -}}

{{/*
Blackbox Prober URL
*/}}
{{- define "custom.blackboxUrl" -}}
{{ ((.Values.global).blackboxUrl) | default "blackbox.blackbox.svc.cluster.local:9115" }}
{{- end -}}
