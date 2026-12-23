; From Helix (MPL-2.0).

((macro
  name: (macro_name) @_name
  params: (macro_params
    (macro_param
      name: (param_name) @_param
      value: (param_value
        (string
          (string_content) @injection.language))))
  (macro_content) @injection.content)
  (#eq? @_name "code")
  (#eq? @_param "language"))

; The macros that are named as the language they hold
((macro
  name: (macro_name) @injection.language
  (macro_content) @injection.content)
  (#any-of? @injection.language "groovy" "html" "php" "python" "ruby" "velocity"))
