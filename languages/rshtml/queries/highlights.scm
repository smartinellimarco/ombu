; From Helix (MPL-2.0).

(start_symbol) @punctuation.special

((start_symbol) @keyword.control.import
  .
  (use_directive))

((start_symbol) @keyword.control.conditional
  .
  (if_stmt))

((start_symbol) @keyword.control.repeat
  .
  (for_stmt))

((start_symbol) @keyword.control.repeat
  .
  (while_stmt))

((start_symbol) @keyword.control.repeat
  .
  (break_))

((start_symbol) @keyword.control.repeat
  .
  (continue_))

((start_symbol) @keyword
  .
  (child_content_directive))

(use_) @keyword.control.import

(as_) @keyword.control.import

(child_content_) @keyword

[
  (break_)
  (continue_)
] @keyword.control.repeat

(else_clause
  head: (rust_text) @keyword.control.conditional)

(hash_symbol) @punctuation.special

(as_clause
  alias: (component_tag_identifier) @namespace)

[
  (component_tag
    name: (component_tag_identifier) @tag)
  (component_tag
    name_close: (component_tag_identifier) @tag)
]

(component_tag_parameter
  name: (rust_identifier) @attribute)

(param_name) @variable.parameter

(string_line) @string

(use_directive
  path: (string_line) @string.special.path)

(number) @constant.numeric.integer

(bool) @constant.builtin.boolean

(equals) @operator

[
  (colon)
  (comma)
  (semicolon)
] @punctuation.delimiter

[
  (close_brace)
  (close_paren)
  (open_brace)
  (open_paren)
  (tag_close)
  (tag_end_open)
  (tag_open)
  (tag_self_close)
] @punctuation.bracket

; @#i
(rust_expr_simple
  "#" @punctuation.special)
