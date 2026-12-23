; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable) @variable

((variable) @variable.builtin
  (#match? @variable.builtin "^(_context|_self|_charset|app|loop)(\\.|$)"))

(name) @variable

(hash_key
  (name) @variable.other.member)

(argument_name) @variable.parameter

(parameter) @variable.parameter

(import_statement
  (name) @namespace)

; Functions, and what comes after | and after is
[
  (filter_identifier)
  (function_identifier)
] @function

((filter_identifier) @function.builtin
  (#any-of? @function.builtin "abs"
    "batch" "capitalize" "column" "convert_encoding" "country_name" "currency_name" "currency_symbol"
    "data_uri" "date" "date_modify" "default" "e" "escape" "filter" "find" "first" "format"
    "format_currency" "format_date" "format_datetime" "format_number" "format_time" "html_to_markdown"
    "inky_to_html" "inline_css" "invoke" "join" "json_encode" "keys" "language_name" "last" "length"
    "locale_name" "lower" "map" "markdown_to_html" "merge" "nl2br" "number_format" "raw" "reduce" "replace"
    "reverse" "round" "shuffle" "singular" "plural" "slice" "slug" "sort" "spaceless" "split" "striptags"
    "timezone_name" "title" "trim" "u" "upper" "url_encode"))

((function_identifier) @function.builtin
  (#any-of? @function.builtin "attribute"
    "block" "constant" "country_names" "currency_names" "cycle" "date" "dump" "enum" "enum_cases"
    "html_classes" "html_cva" "include" "language_names" "locale_names" "max" "min" "parent" "random"
    "range" "script_names" "source" "template_from_string" "timezone_names"))

(test) @function.builtin

(macro_statement
  (method) @function)

[
  (interpolated_string)
  (string)
] @string

; Tags: those an extension brings are functions
(tag) @function

((tag) @keyword
  (#any-of? @keyword "apply"
    "autoescape" "block" "cache" "deprecated" "do" "endapply" "endautoescape" "endblock" "endcache"
    "endembed" "endguard" "endsandbox" "endset" "endwith" "flush" "guard" "sandbox" "set" "types" "with"))

((tag) @keyword.control.import
  (#any-of? @keyword.control.import "embed" "extends" "from" "import" "include" "use"))

((tag) @keyword.function
  (#any-of? @keyword.function "endmacro" "macro"))

((tag) @keyword.directive
  (#any-of? @keyword.directive "endverbatim" "verbatim"))

((tag_statement
  (tag) @_tag
  .
  (variable) @label)
  (#any-of? @_tag "block" "endblock"))

((tag_statement
  (tag) @_tag
  .
  [
    (interpolated_string)
    (string)
  ] @string.special.path)
  (#any-of? @_tag "embed" "extends" "include" "use"))

(conditional) @keyword.control.conditional

(repeat) @keyword.control.repeat

(keyword) @keyword

((keyword) @keyword.storage.type
  (#eq? @keyword.storage.type "set"))

[
  (from_statement
    (keyword) @keyword.control.import)
  (import_statement
    (keyword) @keyword.control.import)
]

(for_statement
  (keyword) @keyword.control.repeat)

(attribute) @keyword

; Literals
[
  (from_statement
    .
    (tag)
    .
    (_) @string.special.path)
  (import_statement
    .
    (tag)
    .
    (_) @string.special.path)
]

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Signs
[
  (binary_operator)
  (operator)
] @operator

([
  (binary_operator)
  (operator)
] @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

[
  "="
  "|"
] @operator

(ternary_expression
  [
    ":"
    "?"
  ] @operator)

[
  ","
  "."
] @punctuation.delimiter

(hash_key
  ":" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(hash
  [
    "{"
    "}"
  ] @punctuation.bracket)

[
  "%}"
  "-%}"
  "-}}"
  "{%"
  "{%-"
  "{%~"
  "{{"
  "{{-"
  "{{~"
  "}}"
  "~%}"
  "~}}"
] @punctuation.special

(interpolated_string
  [
    "#{"
    "}"
  ] @punctuation.special)

(comment) @comment.block
