{{- define "transcribing-lab.fullname" -}}
{{- .Release.Name -}}
{{- end }}
{{- define "transcribing-lab.labels" -}}
app.kubernetes.io/name: transcribing-lab
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}
