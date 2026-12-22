{{- define "trusted-agency-lab.fullname" -}}
{{- .Release.Name -}}
{{- end }}
{{- define "trusted-agency-lab.labels" -}}
app.kubernetes.io/name: trusted-agency-lab
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}
