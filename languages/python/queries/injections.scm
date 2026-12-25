; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

((call
  function: (attribute
    object: (identifier) @_module
    attribute: (identifier) @_name)
  arguments: (argument_list
    "("
    .
    (comment)*
    .
    [
      (string
        (string_content) @injection.content)
      (concatenated_string
        (string
          (string_content) @injection.content))
    ]))
  (#any-of? @_module "re" "regex")
  (#any-of? @_name
    "compile" "findall" "finditer" "fullmatch" "match" "search" "split" "sub" "subn")
  (#set! injection.language "regex")
  (#set! injection.combined "concatenated_string"))

; "%d" % n
((binary_operator
  left: [
    (string
      (string_content) @injection.content)
    (concatenated_string
      (string
        (string_content) @injection.content))
  ]
  operator: "%")
  (#set! injection.language "printf")
  (#set! injection.combined "concatenated_string"))

; `\"` is a `"` in what is of another language
; `{{` is a brace
(escape_interpolation) @injection.escape

((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
