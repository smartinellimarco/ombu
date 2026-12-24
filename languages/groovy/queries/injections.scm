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
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((call_expression
  function: (member_expression
    member: (identifier) @_method)
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_method "matches" "replaceAll" "replaceFirst" "split")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; The steps of Jenkins that run a command
((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "sh")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((call_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "sh")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((entry
  key: (identifier) @_key
  value: (string
    (string_content) @injection.content))
  (#eq? @_key "script")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_step "powershell" "pwsh")
  (#set! injection.language "powershell")
  (#set! injection.combined "parent"))

((command_expression
  function: (identifier) @_step
  arguments: (arguments
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_step "bat")
  (#set! injection.language "batch")
  (#set! injection.combined "parent"))

; /** ... */
((block_comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "javadoc"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
