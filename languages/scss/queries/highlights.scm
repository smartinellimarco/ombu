; From nvim-treesitter (Apache-2.0).

[
  (comment)
] @comment.block

(single_line_comment) @comment.line

(sassdoc_line) @comment.block.documentation

(sassdoc_delimiter) @comment.block.documentation

(tag_name) @tag

(universal_selector) @tag

(nesting_selector) @variable.builtin

(attribute_selector
  (plain_value) @string)

(parenthesized_query
  (keyword_query) @variable.other.member)

[
  "~"
  ">"
  "<"
  "+"
  "-"
  "*"
  "/"
  "="
  "=="
  "!="
  "^="
  "|"
  "|="
  "~="
  "$="
  "*="
  ">="
  "<="
  (range_operator)
] @operator

(binary_expression
  operator: "%" @operator)
[
  (binary_query
    "and" @keyword.operator)
  (binary_query
    "or" @keyword.operator)
  (unary_query
    "not" @keyword.operator)
  (unary_query
    "only" @keyword.operator)
  (style_query
    "and" @keyword.operator)
  (style_query
    "or" @keyword.operator)
  (style_query
    "not" @keyword.operator)
  (scroll_state_query
    "and" @keyword.operator)
  (scroll_state_query
    "or" @keyword.operator)
  (scroll_state_query
    "not" @keyword.operator)
  (if_style_condition
    "and" @keyword.operator)
  (if_style_condition
    "or" @keyword.operator)
  (if_style_condition
    "not" @keyword.operator)
  (binary_expression
    "and" @keyword.operator)
  (binary_expression
    "or" @keyword.operator)
  (unary_expression
    "not" @keyword.operator)
]

(pseudo_element_selector
  "::"
  (tag_name) @attribute)

(pseudo_class_selector
  ":"
  (class_name) @attribute)

(page_pseudo_class) @attribute

[
  (variable_name)
  (variable_value)
] @variable

(container_statement
  (container_name) @variable)

(argument_name) @variable.parameter

[
  (feature_name)
  (identifier)
  (property_name)
] @variable.other.member

(id_name) @label

(class_name) @label

(placeholder_name) @label

(placeholder_selector
  "%" @punctuation.delimiter)

(namespace_name) @namespace

(namespace_selector
  (tag_name) @namespace
  "|")

(variable_module
  (module) @namespace)

(call_expression
  module: (module) @namespace)

(attribute_name) @attribute

[
  (function_name)
  (mixin_name)
] @function

(function_statement
  (name) @function)

(mixin_statement
  (name) @function)

[
  (plain_value)
  (keyword_query)
  (feature_value)
] @constant.builtin

(keyframes_name) @label

[
  "@media"
  "@charset"
  "@namespace"
  "@supports"
  "@keyframes"
  "@container"
  "@layer"
  "@scope"
  "@property"
  "@starting-style"
  "@view-transition"
  "@font-face"
  "@counter-style"
  "@position-try"
  "@font-palette-values"
  "@page"
  "@font-feature-values"
  "@at-root"
  "@debug"
  "@error"
  "@extend"
  "@warn"
  (at_keyword)
  (margin_at_keyword)
  (font_feature_value_keyword)
] @keyword.directive

[
  (to)
  (from)
] @keyword

[
  (important)
  (default)
  (global)
  (optional)
] @keyword.storage.modifier
[
  (as_clause
    "as" @keyword)
  (with_clause
    "with" @keyword)
  (visibility_clause
    "hide" @keyword)
  (visibility_clause
    "show" @keyword)
]

[
  (selector_query
    "selector" @function.builtin)
  (style_query
    "style" @function.builtin)
  (scroll_state_query
    "scroll-state" @function.builtin)
  (font_tech_query
    "font-tech" @function.builtin)
  (font_format_query
    "font-format" @function.builtin)
  (at_rule_query
    "at-rule" @function.builtin)
  (named_feature_query
    "named-feature" @function.builtin)
  (import_layer
    "layer" @function.builtin)
  (import_supports
    "supports" @function.builtin)
  (if_style_condition
    "style" @function.builtin)
  (if_media_condition
    "media" @function.builtin)
  (if_supports_condition
    "supports" @function.builtin)
  (if_sass_condition
    "sass" @function.builtin)
]

[
  (if_expression
    (function_name) @function.builtin)
  (attr_expression
    (function_name) @function.builtin)
  (attr_type_function
    (function_name) @function.builtin)
]

(attr_type
  (keyword) @keyword)

(syntax_type) @type

(if_else_condition) @keyword.control.conditional

(style_condition
  (property_name) @variable.other.member)

(scroll_state_condition
  (state_name) @variable.other.member
  (state_value) @constant.builtin)

[
  "@function"
  "@mixin"
] @keyword.function

"@return" @keyword.control.return

[
  "@else"
  "@if"
] @keyword.control.conditional

(else_if_clause
  "if" @keyword.control.conditional)
[
  "@while"
  "@each"
  "@for"
] @keyword.control.repeat

(for_statement
  "through" @keyword.control.repeat)

(for_statement
  "from" @keyword.control.repeat)

(each_statement
  "in" @keyword.control.repeat)

[
  "@forward"
  "@import"
  "@include"
  "@use"
] @keyword.control.import
((property_name) @variable
  (#match? @variable "^\\-\\-"))

((plain_value) @variable
  (#match? @variable "^\\-\\-"))

(string_value) @string

(color_value) @constant.numeric

(integer_value) @constant.numeric.integer

(float_value) @constant.numeric.float

(unit) @type

(boolean_value) @constant.builtin.boolean

(null_value) @constant.builtin

[
  ","
  ":"
  "."
  "::"
  ";"
] @punctuation.delimiter

(id_selector
  "#" @punctuation.delimiter)

[
  "{"
  ")"
  "("
  "}"
  "["
  "]"
] @punctuation.bracket

(interpolation
  "#{" @punctuation.special
  "}" @punctuation.special)

(pseudo_class_selector
  (class_name) @attribute)

[
  (key)
  (value)
] @variable

(use_alias) @namespace

(layer_name) @label

"..." @operator

(nesting_value) @variable.builtin

(scope_end
  "to" @keyword)

(counter_style_statement
  (name) @label)

(parameters
  [
    (parameter
      (variable_name) @variable.parameter)
    (rest_parameter
      (variable_name) @variable.parameter)
  ])

[
  ">>>"
  "/deep/"
] @operator

(attribute_flag) @keyword.storage.modifier

[
  "using"
  "returns"
  "of"
] @keyword
