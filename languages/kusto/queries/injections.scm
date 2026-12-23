((comment) @injection.content
  (#set! injection.language "comment"))

((call
  function: (identifier) @_function
  arguments: (arguments
    .
    "("
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_function "countof" "extract" "extract_all" "trim" "trim_end" "trim_start")
  (#set! injection.language "regex"))

((call
  function: (identifier) @_function
  arguments: (arguments
    ","
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_function "replace_regex")
  (#set! injection.language "regex"))

(binary_expression
  "regex"
  .
  (string
    (string_content) @injection.content)
  (#set! injection.language "regex"))
