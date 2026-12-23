; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(section_header) @markup.heading

(text_chunk) @string

; What a test and a keyword are named, and the keywords they call
(test_case_definition
  (name) @function)

(keyword_definition
  (name) @function)

(keyword_invocation
  (keyword) @function.method)

(variable_assignment
  (arguments
    .
    (argument
      (text_chunk) @function.method)))

; Settings
(setting_name) @keyword

((setting_name) @keyword.control.import
  (#match? @keyword.control.import "^(?i)(library|resource|variables)$"))

[
  (keyword_setting_name)
  (test_case_setting_name)
] @attribute

((setting_statement
  name: (_) @_name
  (arguments
    .
    (argument) @namespace))
  (#match? @_name "^(?i)(library)$"))

((setting_statement
  name: (_) @_name
  (arguments
    .
    (argument) @string.special.path))
  (#match? @_name "^(?i)(resource|variables)$"))

((setting_statement
  name: (_) @_name
  (arguments) @comment.block.documentation)
  (#match? @_name "^(?i)documentation$"))

((keyword_setting
  name: (_) @_name
  (arguments) @comment.block.documentation)
  (#match? @_name "^(?i)documentation$"))

((test_case_setting
  name: (_) @_name
  (arguments) @comment.block.documentation)
  (#match? @_name "^(?i)documentation$"))

((setting_statement
  name: (_) @_name
  (arguments
    (argument
      (text_chunk) @comment.block.documentation)))
  (#match? @_name "^(?i)documentation$"))

((keyword_setting
  name: (_) @_name
  (arguments
    (argument
      (text_chunk) @comment.block.documentation)))
  (#match? @_name "^(?i)documentation$"))

((test_case_setting
  name: (_) @_name
  (arguments
    (argument
      (text_chunk) @comment.block.documentation)))
  (#match? @_name "^(?i)documentation$"))

; Variables
(variable_name) @variable

(variable_key) @variable.other.member

((keyword_setting
  name: (_) @_name
  (arguments
    (argument
      .
      (scalar_variable
        (variable_name) @variable.parameter))))
  (#match? @_name "^(?i)arguments$"))

[
  "${"
  "@{"
  "&{"
  "${{"
  "}}"
] @punctuation.special

[
  (dictionary_variable
    "}" @punctuation.special)
  (list_variable
    "}" @punctuation.special)
  (scalar_variable
    "}" @punctuation.special)
  (variable_assignment
    "}" @punctuation.special)
]

(variable_assignment
  " =" @operator)

(variable_definition
  " =" @operator)

[
  "["
  "]"
] @punctuation.bracket

(ellipses) @punctuation.special

; Control
"RETURN" @keyword.control.return

[
  "FOR"
  "IN"
  "IN ENUMERATE"
  "IN RANGE"
  "IN ZIP"
  "WHILE"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

[
  (for_statement
    "END" @keyword.control.repeat)
  (while_statement
    "END" @keyword.control.repeat)
]

[
  "ELSE"
  "ELSE IF"
  "IF"
] @keyword.control.conditional

(if_statement
  "END" @keyword.control.conditional)

[
  "EXCEPT"
  "FINALLY"
  "TRY"
] @keyword.control.exception

[
  (try_statement
    "END" @keyword.control.exception)
  (try_statement
    (else_statement
      "ELSE" @keyword.control.exception))
]

[
  (comment)
  (extra_text)
] @comment.line
