; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

((method_invocation
  object: (identifier) @_class
  name: (identifier) @_method
  arguments: (argument_list
    .
    (string_literal
      (string_fragment) @injection.content)))
  (#eq? @_class "Pattern")
  (#any-of? @_method "compile" "matches")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((method_invocation
  name: (identifier) @_method
  arguments: (argument_list
    .
    (string_literal
      (string_fragment) @injection.content)))
  (#any-of? @_method "matches" "replaceAll" "replaceFirst" "split")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; String.format("%d", n), and with a Locale before
((method_invocation
  name: (identifier) @_name
  arguments: (argument_list
    .
    (field_access)?
    .
    (string_literal
      (string_fragment) @injection.content)))
  (#any-of? @_name "format" "printf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; "%d".formatted(n)
((method_invocation
  object: (string_literal
    (string_fragment) @injection.content)
  name: (identifier) @_name)
  (#eq? @_name "formatted")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; /** ... */
((block_comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "javadoc"))

; ///, of Java 23
((line_comment) @injection.content
  (#match? @injection.content "^///(\\s|$)")
  (#set! injection.combined "lines")
  (#set! injection.language "javadoc"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
