; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; The patterns of switch -regex, -match, -replace and -split
((switch_statement
  (switch_parameters
    (switch_parameter) @_parameter)
  (switch_body
    (switch_clauses
      (switch_clause
        (switch_clause_condition) @injection.content))))
  (#match? @_parameter "(?i)^-regex$")
  (#match? @injection.content "^[\"'].*[\"']$")
  (#set! injection.include-children)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((comparison_expression
  (comparison_operator) @_operator
  (additive_expression
    (multiplicative_expression
      (format_expression
        (range_expression
          (array_literal_expression
            .
            (unary_expression
              (string_literal
                [
                  (expandable_string_literal)
                  (verbatim_string_characters)
                ] @injection.content))))))))
  (#match? @_operator "(?i)^-[ci]?(match|notmatch|replace|split)$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
