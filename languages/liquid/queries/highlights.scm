; Names
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "block" "content_for_header" "content_for_index" "content_for_layout" "forloop" "jekyll" "page" "section"
    "settings" "site" "tablerowloop"))

(access
  property: (identifier) @variable.other.member)

(argument
  name: (_) @variable.parameter)

(argument
  name: (access
    [
      (identifier)
      "."
    ] @variable.parameter))

(parameter
  name: (identifier) @variable.parameter)

(filter_name) @function

((filter_name) @function.builtin
  (#any-of? @function.builtin
    "abs" "append" "at_least" "at_most" "capitalize" "ceil" "compact" "concat" "date" "default" "divided_by"
    "downcase" "escape" "escape_once" "find" "find_index" "first" "floor" "has" "join" "last" "lstrip" "map" "minus"
    "modulo" "newline_to_br" "plus" "prepend" "reject" "remove" "remove_first" "remove_last" "replace"
    "replace_first" "replace_last" "reverse" "round" "rstrip" "size" "slice" "sort" "sort_natural" "split" "strip"
    "strip_html" "strip_newlines" "sum" "times" "truncate" "truncatewords" "uniq" "upcase" "url_decode" "url_encode"
    "where"))

(custom_keyword) @keyword

; Literals
(string) @string

((number) @constant.numeric.integer
  (#not-match? @constant.numeric.integer "\\."))

((number) @constant.numeric.float
  (#match? @constant.numeric.float "\\."))

(boolean) @constant.builtin.boolean

(nil) @constant.builtin

(layout_statement
  "none" @constant.builtin)

(capture_statement
  name: (string) @variable)

(path) @string.special.path

(render_statement
  file: (string) @string.special.path)

(include_statement
  file: (string) @string.special.path)

(section_statement
  file: (string) @string.special.path)

(sections_statement
  file: (string) @string.special.path)

(layout_statement
  file: (string) @string.special.path)

(language) @label

; Keywords
[
  "case"
  "else"
  "elsif"
  "endcase"
  "endif"
  "endifchanged"
  "endunless"
  "if"
  "ifchanged"
  "unless"
  "when"
] @keyword.control.conditional

(when_clause
  "or" @keyword.control.conditional)

[
  "by"
  "cycle"
  "endfor"
  "endpaginate"
  "endtablerow"
  "for"
  "in"
  "paginate"
  "reversed"
  "tablerow"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(for_statement
  (else_clause
    "else" @keyword.control.repeat))

(tablerow_statement
  (else_clause
    "else" @keyword.control.repeat))

[
  "content_for"
  "include"
  "include_cached"
  "include_relative"
  "layout"
  "link"
  "post_url"
  "render"
  "section"
  "sections"
] @keyword.control.import

(render_statement
  [
    "as"
    "for"
    "with"
  ] @keyword.control.import)

(include_statement
  [
    "as"
    "for"
    "with"
  ] @keyword.control.import)

[
  "assign"
  "capture"
  "decrement"
  "endcapture"
  "increment"
] @keyword.storage.type

[
  "echo"
  "endform"
  "endhighlight"
  "form"
  "highlight"
  "liquid"
] @keyword

[
  "enddoc"
  "endjavascript"
  "endraw"
  "endschema"
  "endstyle"
  "endstylesheet"
  "doc"
  "javascript"
  "raw"
  "schema"
  "style"
  "stylesheet"
] @keyword.directive

(binary_expression
  [
    "and"
    "contains"
    "or"
  ] @keyword.operator)

; Signs
[
  "!="
  "<"
  "<="
  "<>"
  "="
  "=="
  ">"
  ">="
  "|"
] @operator

(range
  ".." @operator)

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
] @punctuation.bracket

[
  "%}"
  "-%}"
  "-}}"
  "{%"
  "{{"
  "{{-"
  "}}"
] @punctuation.special

; Comments
(comment) @comment.block

((comment) @comment.line
  (#match? @comment.line "^#"))

(doc_content) @comment.block.documentation

[
  "@description"
  "@example"
  "@param"
  "@prompt"
] @keyword.directive

(doc_param
  (type) @type)

(doc_param
  [
    "{"
    "}"
  ] @punctuation.bracket)

(doc_param
  name: (identifier) @variable.parameter)
