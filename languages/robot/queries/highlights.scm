; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(section_header) @markup.heading

(text_chunk) @string

; What a test and a keyword are named, and the keywords they call
(name
  (text_chunk) @function)

(keyword
  (text_chunk) @function.method)

; `Run Keyword If    ${a}    Log    b    ELSE    Log    c`
((keyword_invocation
  (keyword) @_keyword
  (arguments
    (argument
      (text_chunk) @keyword.control.conditional)))
  (#match? @_keyword "^(?i)run keyword")
  (#any-of? @keyword.control.conditional "ELSE" "ELSE IF"))

((keyword_invocation
  (keyword) @_keyword
  (arguments
    (argument
      (text_chunk) @keyword.operator)))
  (#match? @_keyword "^(?i)run keywords$")
  (#eq? @keyword.operator "AND"))

; Settings
(setting_statement
  name: (setting_name) @keyword)

((setting_statement
  name: (setting_name) @keyword.control.import)
  (#match? @keyword.control.import "^(?i)(library|resource|variables)$"))

(setting
  name: (setting_name) @attribute)

((setting_statement
  name: (setting_name) @_name
  (arguments
    .
    (argument
      (text_chunk) @namespace)))
  (#match? @_name "^(?i)library$"))

((setting_statement
  name: (setting_name) @_name
  (arguments
    (argument
      (text_chunk) @keyword.control.import)))
  (#match? @_name "^(?i)library$")
  (#any-of? @keyword.control.import "AS" "WITH NAME"))

((setting_statement
  name: (setting_name) @_name
  (arguments
    .
    (argument
      (text_chunk) @string.special.path)))
  (#match? @_name "^(?i)(resource|variables)$"))

((_
  name: (setting_name) @_name
  (arguments
    (argument
      (text_chunk) @comment.block.documentation)))
  (#match? @_name "^(?i)documentation$"))

; [Setup] and the like run a keyword, or none
((_
  name: (setting_name) @_name
  (arguments
    .
    (argument
      (text_chunk) @function.method)))
  (#match? @_name "^(?i)((suite |test |task )?(setup|teardown)|(test |task )?template)$"))

((_
  name: (setting_name) @_name
  (arguments
    .
    (argument
      (text_chunk) @constant.builtin)))
  (#match? @_name "^(?i)((suite |test |task )?(setup|teardown)|(test |task )?template)$")
  (#match? @constant.builtin "^(?i)none$"))

; Variables
(variable_name) @variable

[
  (attribute)
  (variable_key)
] @variable.other.member

((attribute) @function.method
  .
  (brackets
    "("))

((setting
  name: (setting_name) @_name
  (arguments
    (argument
      .
      (_
        (variable_name) @variable.parameter))))
  (#match? @_name "^(?i)arguments$"))

(type) @type

(pattern) @string.regexp

(python_string) @string

(number) @constant.numeric

((variable_name) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(?i)(true|false)$"))

((variable_name) @constant.builtin
  (#match? @constant.builtin "^(?i)(none|null)$"))

(escape_sequence) @constant.character.escape

; Signs
[
  "/"
  "="
  (operator)
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "${"
  "${{"
  "%{"
  "&{"
  "&{{"
  "@{"
  "@{{"
  "}}"
  (ellipses)
] @punctuation.special

[
  (dictionary_variable
    "}" @punctuation.special)
  (environment_variable
    "}" @punctuation.special)
  (list_variable
    "}" @punctuation.special)
  (python_expression
    [
      "$"
      "}"
    ] @punctuation.special)
  (scalar_variable
    "}" @punctuation.special)
]

; Control
"VAR" @keyword.storage.type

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

(group_statement
  [
    "END"
    "GROUP"
  ] @keyword.control)

[
  "ELSE"
  "ELSE IF"
  "IF"
] @keyword.control.conditional

(if_statement
  "END" @keyword.control.conditional)

[
  "AS"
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

(comment) @comment.line
