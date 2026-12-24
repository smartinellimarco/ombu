{{- define "a.name" -}}
^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
{{- .Values.name | trunc 63 -}}
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
{{- end }}
^^^^^^^^^^ @gotmpl
{{- define "a.labels" -}}
^^^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
app: {{ include "a.name" . }}
^^^^^ @yaml
     ^^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
{{ include "a.more" . }}
^^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
{{- if .Values.version }}
^^^^^^^^^^^^^^^^^^^^^^^^^ @gotmpl
version: "{{ .Values.version }}-b"
^^^^^^^^^^ @yaml
          ^^^^^^^^^^^^^^^^^^^^^ @gotmpl
                               ^^^ @yaml
{{- end }}
^^^^^^^^^^ @gotmpl
{{- end }}
^^^^^^^^^^ @gotmpl
