{{- define "concierge-platform.labels" -}}
app.kubernetes.io/part-of: concierge-platform
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end -}}
