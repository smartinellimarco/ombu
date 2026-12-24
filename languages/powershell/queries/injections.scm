((comment) @injection.content
  (#set! injection.language "comment"))

; What has escapes that aren't of its language is one text
((switch_statement
  (command_parameter) @_parameter
  body: (switch_body
    (switch_clause
      condition: (_
        (string_content) @injection.content))))
  (#match? @_parameter "(?i)^-regex$")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

((binary_expression
  operator: (operator) @_operator
  right: [
    (_
      (string_content) @injection.content)
    (array_literal
      .
      (_
        (string_content) @injection.content))
  ])
  (#match? @_operator "(?i)^-[ci]?(match|notmatch|replace|split)$")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

; [regex]::Match($a, 'b'), and the ones of its kind
((invocation_expression
  object: (type_literal) @_type
  member: (identifier) @_name
  arguments: (argument_list
    .
    (_)
    .
    (_
      (string_content) @injection.content)))
  (#match? @_type "(?i)^\\[(System\\.Text\\.RegularExpressions\\.)?regex\\]$")
  (#match? @_name "(?i)^(IsMatch|Match|Matches|Replace|Split)$")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

; [regex]'a'
((cast_expression
  type: (type_literal) @_type
  value: (_
    (string_content) @injection.content))
  (#match? @_type "(?i)^\\[(System\\.Text\\.RegularExpressions\\.)?regex\\]$")
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

; {"a": 1} | ConvertFrom-Json
((pipeline
  .
  (_
    (string_content) @injection.content)
  .
  "|"
  .
  (command
    name: (command_name) @_name))
  (#match? @_name "(?i)^ConvertFrom-Json$")
  (#set! injection.combined "parent")
  (#set! injection.language "json"))

; Add-Type @" … "@ is of C#
((command
  name: (command_name) @_name
  [
    (here_string
      (string_content) @injection.content)
    (verbatim_here_string
      (string_content) @injection.content)
  ])
  (#match? @_name "(?i)^Add-Type$")
  (#set! injection.combined "parent")
  (#set! injection.language "c-sharp"))

; What is put in reads as a word
(string
  [
    (braced_variable)
    (sub_expression)
    (variable)
  ] @injection.word)

(here_string
  [
    (braced_variable)
    (sub_expression)
    (variable)
  ] @injection.word)

; `" is a " in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^`[^a-zA-Z0-9\n]"))

; and a `n breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^`[nr]$"))
