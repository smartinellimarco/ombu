; inherits: hcl
; From Helix (MPL-2.0).

; https://docs.docker.com/build/bake/reference/#targetdockerfile-inline
((attribute
  (identifier) @_name
  (expression
    (template_expr
      (heredoc_template
        (template_literal) @injection.content))))
  (#eq? @_name "dockerfile-inline")
  (#set! injection.language "dockerfile")
  (#set! injection.combined "parent"))

((function_call
  (identifier) @_name
  (function_arguments
    .
    (expression
      (literal_value
        (string_lit
          (template_literal) @injection.content)))))
  (#any-of? @_name "regex" "regexall")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))
