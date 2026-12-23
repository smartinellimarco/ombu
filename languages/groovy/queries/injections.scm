([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

(string
  [
    "$/"
    "/"
  ]
  (string_content) @injection.content
  (#set! injection.language "regex"))

((call_expression
  function: (member_expression
    member: (identifier) @_method)
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_method "matches" "replaceAll" "replaceFirst" "split")
  (#set! injection.language "regex"))

; The steps of Jenkins that run a command
((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "sh")
  (#set! injection.language "bash"))

((call_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "sh")
  (#set! injection.language "bash"))

((entry
  key: (identifier) @_key
  value: (string
    (string_content) @injection.content))
  (#eq? @_key "script")
  (#set! injection.language "bash"))

((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_step "powershell" "pwsh")
  (#set! injection.language "powershell"))

((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "bat")
  (#set! injection.language "batch"))

; /** ... */
((block_comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "javadoc"))
