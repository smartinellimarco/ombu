((comment) @injection.content
  (#set! injection.language "comment"))

; The body of a function is in SQL, or in what it says
((dollar_content) @injection.content
  (#set! injection.language "sql"))

((create_routine
  (identifier) @_language
  .
  (identifier) @injection.language
  (dollar_string
    (dollar_content) @injection.content))
  (#match? @_language "^(?i:language)$"))

((create_routine
  (dollar_string
    (dollar_content) @injection.content)
  (identifier) @_language
  .
  (identifier) @injection.language)
  (#match? @_language "^(?i:language)$"))

; Templates, as in dbt
([
  (template)
  (template_statement)
] @injection.content
  (#set! injection.language "jinja")
  (#set! injection.combined))
