; From Helix (MPL-2.0).

[
  (asy_environment)
  (asydef_environment)
  (brack_group)
  (comment_environment)
  (curly_group)
  (curly_group_key_value)
  (displayed_equation)
  (listing_environment)
  (luacode_environment)
  (math_environment)
  (minted_environment)
  (pycode_environment)
  (sageblock_environment)
  (sagesilent_environment)
  (verbatim_environment)
] @indent

; An argument on a line of its own, and a `{` alone in LaTeX 3, whose names have a `:` or a `_`
((generic_command
  command: (_) @anchor
  arg: (_) @indent)
  (#match? @indent "^[{][^\n]")
  (#not-same-line? @anchor @indent))

((generic_command
  command: (_) @anchor
  arg: (_) @indent)
  (#match? @anchor "[:_]")
  (#match? @indent "^[{]\n")
  (#not-same-line? @anchor @indent))

; \cs_new:Npn \a:n #1
;   {
((generic_command
  command: (_) @anchor)
  .
  (text
    (placeholder))
  .
  (line_comment)*
  .
  (curly_group) @indent
  (#match? @anchor "[:_]")
  (#not-same-line? @anchor @indent))

; What is in the document starts at the margin, and the code that a `.dtx` documents too
((generic_environment
  (begin
    name: (_
      (_) @_name))) @indent
  (#not-any-of? @_name "document" "documentation" "environment" "implementation" "macro" "macrocode" "variable"))

[
  "]"
  "}"
] @outdent

[
  (comment)
  (source_code)
] @opaque

"\\]" @outdent

((end
  name: (_
    (_) @_name)) @outdent
  (#not-any-of? @_name "document" "documentation" "environment" "implementation" "macro" "macrocode" "variable"))

(ERROR
  (begin
    name: (_
      (_) @_name)) @indent @extend
  (#not-any-of? @_name "document" "documentation" "environment" "implementation" "macro" "macrocode" "variable"))

; What is left open
((generic_command
  command: (command_name) @_name) @indent @extend
  (#match? @_name "^\\\\\\["))
