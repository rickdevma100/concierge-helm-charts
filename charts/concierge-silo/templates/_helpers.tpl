{{- define "concierge-silo.namespace" -}}
{{- printf "%s-%s" .Values.namespacePrefix .Values.tenantSlug -}}
{{- end -}}

{{- define "concierge-silo.host" -}}
{{- if .Values.ingress.host -}}
{{- .Values.ingress.host -}}
{{- else -}}
{{- printf "%s.%s" .Values.tenantSlug .Values.baseDomain -}}
{{- end -}}
{{- end -}}

{{- define "concierge-silo.labels" -}}
app.kubernetes.io/part-of: concierge-silo
app.kubernetes.io/managed-by: {{ .Release.Service }}
concierge.io/tenant: {{ .Values.tenantSlug | quote }}
concierge.io/tier: {{ .Values.tier | quote }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end -}}
