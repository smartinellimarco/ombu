(section
  (request_separator
    value: (_) @name)) @definition.section

; One with no name is its url
(section
  (request_separator
    !value)
  request: (request
    url: (_) @name)) @definition.section

((section
  request: (request
    url: (_) @name)) @definition.section
  (#not-match? @definition.section "^###"))

(variable_declaration
  name: (_) @name) @definition.variable
