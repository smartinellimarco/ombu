; inherits: _html,c-sharp

; Components
((tag_name) @type
  (#match? @type "^[A-Z]"))

[
  (html_comment)
  (razor_comment)
] @comment.block

(razor_escape) @constant.character.escape

; From markup to C#
[
  (razor_block
    "@" @punctuation.special)
  (razor_code
    "@" @punctuation.special)
  (razor_directive
    "@" @punctuation.special)
  (razor_explicit_expression
    "@" @punctuation.special)
  (razor_implicit_expression
    "@" @punctuation.special)
  (razor_line
    "@:" @punctuation.special)
  (razor_section
    "@" @punctuation.special)
  (razor_statement
    "@" @punctuation.special)
  (razor_template
    "@" @punctuation.special)
]

[
  (razor_attribute_value)
  (razor_explicit_expression)
  (razor_implicit_expression)
] @none

; Directives
[
  "addTagHelper"
  "attribute"
  "code"
  "functions"
  "implements"
  "inherits"
  "inject"
  "layout"
  "model"
  "page"
  "preservewhitespace"
  "removeTagHelper"
  "rendermode"
  "section"
  "tagHelperPrefix"
  "typeparam"
] @keyword.directive

(razor_directive
  (using_directive
    "using" @keyword.control.import))

(razor_directive
  (string_literal) @string.special.path)

(razor_directive
  name: (identifier) @variable.other.member)

(razor_section
  name: (identifier) @label)

(razor_tag_helper) @string

; Markup
(attribute
  "=" @punctuation.delimiter)

(razor_attribute_value
  [
    "'"
    "\""
  ] @punctuation.delimiter)

[
  (end_tag
    ">" @punctuation.bracket)
  (start_tag
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (self_closing_tag
    "<" @punctuation.bracket)
]

; @true
((razor_implicit_expression
  (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))

((razor_implicit_expression
  (identifier) @constant.builtin)
  (#eq? @constant.builtin "null"))
