; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "__tera_context" "loop"))

(member_expression
  property: (identifier) @variable.other.member)

(keyword_argument
  name: (identifier) @variable.parameter)

(parameter_list
  (identifier) @variable.parameter)

(optional_parameter
  name: (identifier) @variable.parameter)

; Functions, and what comes after | and after is
(call_expression
  name: (identifier) @function)

((call_expression
  !scope
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "get_env" "get_random" "now" "range" "throw"))

(call_expression
  scope: (identifier) @namespace)

(import_statement
  scope: (identifier) @namespace)

(filter_expression
  filter: (identifier) @function)

(filter_statement
  filter: (identifier) @function)

(test_expression
  test: (identifier) @function)

([
  (filter_expression
    filter: (identifier) @function.builtin)
  (filter_statement
    filter: (identifier) @function.builtin)
]
  (#any-of? @function.builtin "abs"
    "addslashes" "as_str" "capitalize" "concat" "date" "default" "escape" "escape_xml" "filesizeformat"
    "filter" "first" "float" "get" "group_by" "indent" "int" "join" "json_encode" "last" "length"
    "linebreaksbr" "lower" "map" "nth" "pluralize" "replace" "reverse" "round" "safe" "slice" "slugify"
    "sort" "spaceless" "split" "striptags" "title" "trim" "trim_end" "trim_end_matches" "trim_start"
    "trim_start_matches" "truncate" "unique" "upper" "urlencode" "urlencode_strict" "wordcount"))

((test_expression
  test: (identifier) @function.builtin)
  (#any-of? @function.builtin "containing"
    "defined" "divisibleby" "ending_with" "even" "iterable" "matching" "number" "object" "odd"
    "starting_with" "string" "undefined"))

(macro_statement
  (identifier) @function)

(block_statement
  (identifier) @label)

; Literals
(string) @string

(bool) @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(comment_tag) @comment.block

; Keywords
[
  "elif"
  "else"
  "endif"
  "if"
] @keyword.control.conditional

[
  "break"
  "continue"
  "endfor"
  "for"
] @keyword.control.repeat

(for_statement
  (else_clause
    "else" @keyword.control.repeat))

[
  "as"
  "extends"
  "ignore"
  "import"
  "include"
  "missing"
] @keyword.control.import

[
  "endmacro"
  "macro"
] @keyword.function

[
  "set"
  "set_global"
] @keyword.storage.type

[
  "block"
  "endblock"
  "endfilter"
  "filter"
] @keyword

[
  "endraw"
  "raw"
] @keyword.directive

[
  "and"
  "in"
  "is"
  "not"
  "or"
] @keyword.operator

(for_statement
  "in" @keyword.control.repeat)

; Signs
[
  "!="
  "%"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "|"
  "~"
] @operator

[
  ","
  "."
  "::"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  "{%"
  "{%-"
  "%}"
  "-%}"
  "{{"
  "{{-"
  "}}"
  "-}}"
] @punctuation.special

(frontmatter_delimiter) @punctuation.special
