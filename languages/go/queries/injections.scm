; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^//go:generate")
  (#offset! @injection.content 0 14 0 0)
  (#set! injection.language "bash"))

; cgo: the comment over `import "C"`
((comment) @injection.content
  .
  (import_declaration
    (import_spec
      path: (interpreted_string_literal) @_path))
  (#eq? @_path "\"C\"")
  (#match? @injection.content "^/\\*")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "c"))

((call_expression
  function: (selector_expression
    operand: (identifier) @_module)
  arguments: (argument_list
    .
    (_
      [
        (raw_string_literal_content)
        (interpreted_string_literal_content)
      ] @injection.content)))
  (#eq? @_module "regexp")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; Printf("...", x)
((call_expression
  function: (selector_expression
    field: (field_identifier) @_name)
  arguments: (argument_list
    .
    (_
      [
        (raw_string_literal_content)
        (interpreted_string_literal_content)
      ] @injection.content)))
  (#any-of? @_name
    "Errorf" "Fatalf" "Infof" "Logf" "Panicf" "Printf" "Scanf" "Skipf" "Sprintf" "Warnf")
  (#set! injection.language "go-format-string"))

; Fprintf(out, "...", x)
((call_expression
  function: (selector_expression
    field: (field_identifier) @_name)
  arguments: (argument_list
    .
    (_)
    .
    (_
      [
        (raw_string_literal_content)
        (interpreted_string_literal_content)
      ] @injection.content)))
  (#any-of? @_name "Appendf" "Fprintf" "Fscanf" "Sscanf")
  (#set! injection.language "go-format-string"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
