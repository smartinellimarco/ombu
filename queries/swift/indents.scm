; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array_literal)
  (array_type)
  (attribute)
  (class_body)
  (computed_getter)
  (computed_modify)
  (computed_property)
  (computed_setter)
  (dictionary_literal)
  (dictionary_type)
  (didset_clause)
  (enum_class_body)
  (enum_type_parameters)
  (function_body)
  (lambda_literal)
  (protocol_body)
  (protocol_property_requirements)
  (switch_entry)
  (tuple_expression)
  (tuple_type)
  (type_parameters)
  (value_arguments)
  (willset_clause)
  (willset_didset_block)
] @indent

[
  ")"
  ">"
  "]"
] @outdent

[
  (multi_line_string_literal)
  (multiline_comment)
  (raw_string_literal)
] @opaque

("}" @outdent
  (#not-has-parent? @outdent "switch_statement"))

; What goes below a `case`, before it has anything
(switch_entry
  ":" @indent @extend)

(catch_block
  "{" @anchor) @indent

(do_statement
  "{" @anchor) @indent

(for_statement
  "{" @anchor) @indent

(guard_statement
  "{" @anchor) @indent

(if_statement
  "{" @anchor) @indent

(repeat_while_statement
  "{" @anchor) @indent

(while_statement
  "{" @anchor) @indent

; Its parameters, one on each line
(function_declaration
  "(" @anchor) @indent

(init_declaration
  "(" @anchor) @indent

(protocol_function_declaration
  "(" @anchor) @indent

(subscript_declaration
  "(" @anchor) @indent

(additive_expression) @indent

(conjunction_expression) @indent

(disjunction_expression) @indent

; A chain that goes on in the next line
([
  (navigation_expression
    target: (_) @_object
    suffix: (navigation_suffix
      "." @_dot))
  (call_expression
    .
    (navigation_expression
      target: (_) @_object
      suffix: (navigation_suffix
        "." @_dot)))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

((call_expression
  .
  (navigation_expression
    target: (call_expression
      (call_suffix
        [
          (value_arguments
            ")" @_end)
          (lambda_literal
            "}" @_end)
        ]))
    suffix: (navigation_suffix
      "." @_dot))) @indent
  (#not-same-line? @_end @_dot))

((assignment
  "=" @_sign
  result: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((property_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))
