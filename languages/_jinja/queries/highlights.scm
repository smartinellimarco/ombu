(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "caller" "kwargs" "loop" "self" "varargs"))

(property) @variable.other.member

(argument_name) @variable.parameter

(parameter
  name: (identifier) @variable.parameter)

(arrow_function
  parameters: [
    (identifier) @variable.parameter
    (parenthesized_expression
      (identifier) @variable.parameter)
    (tuple
      (identifier) @variable.parameter)
  ])

; Functions, filters and tests
(call
  function: (identifier) @function)

(call
  function: (member
    property: (property) @function.method))

; {{ macros::input() }}
(member
  object: (identifier) @namespace
  "::")

(call
  function: (member
    "::"
    property: (property) @function))

[
  (filter_name)
  (macro_name)
  (test_name)
] @function

((test_name) @function.builtin
  (#any-of? @function.builtin
    "boolean" "callable" "constant" "containing" "defined" "divisible by" "divisibleby" "empty"
    "ending_with" "eq" "equalto" "escaped" "even" "filter" "float" "ge" "gt" "in" "integer" "iterable" "le"
    "lower" "lt" "mapping" "matching" "ne" "number" "object" "odd" "same as" "sameas" "sequence"
    "starting_with" "string" "test" "undefined" "upper"))

((test_name) @constant.builtin
  (#any-of? @constant.builtin "None" "none" "null"))

((test_name) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True" "false" "true"))

; Tags. The ones that aren't here are of the project.
(tag_name) @keyword

(tag
  name: (tag_name) @function)

((tag
  name: (tag_name) @keyword)
  (#any-of? @keyword
    "blocktrans" "csrf_token" "cycle" "debug" "deprecated" "do" "firstof" "flush" "form_theme" "lorem" "now" "partial"
    "props" "querystring" "regroup" "resetcycle" "static" "templatetag" "trans" "translate" "types" "url" "widthratio"))

((tag_name) @keyword.control.conditional
  (#any-of? @keyword.control.conditional
    "case" "default" "elif" "else" "elseif" "elsif" "endguard" "endif" "endifAsync" "endifchanged" "endswitch" "guard"
    "if" "ifAsync" "ifchanged" "switch"))

((tag_name) @keyword.control.repeat
  (#any-of? @keyword.control.repeat
    "asyncAll" "asyncEach" "break" "continue" "empty" "endall" "endasyncAll" "endasyncEach" "endeach" "endfor" "for"))

(for_statement
  alternative: (clause
    name: (tag_name) @keyword.control.repeat))

((tag_name) @keyword.control.import
  (#any-of? @keyword.control.import
    "embed" "endembed" "extends" "from" "import" "include" "load" "use"))

((tag_name) @keyword.function
  (#any-of? @keyword.function "endmacro" "macro"))

((tag_name) @keyword.storage.type
  (#any-of? @keyword.storage.type "endset" "set" "set_global"))

((tag_name) @keyword.directive
  (#any-of? @keyword.directive "endraw" "endverbatim" "raw" "verbatim"))

(block_name) @label

; What goes between the values of a tag
([
  (body_statement
    (identifier) @keyword)
  (tag
    (identifier) @keyword)
]
  (#any-of? @keyword "as" "asvar" "noop" "notrimmed" "only" "silent" "trimmed" "with"))

((body_statement
  name: (tag_name) @_tag
  (identifier) @keyword)
  (#any-of? @_tag "blocktrans" "blocktranslate" "trans")
  (#any-of? @keyword "context" "count" "from" "into"))

((tag
  name: (tag_name) @_tag
  (identifier) @keyword)
  (#any-of? @_tag "load" "regroup" "trans" "translate")
  (#any-of? @keyword "by" "context" "from"))

((tag
  name: (tag_name) @_tag
  (identifier) @keyword.control.import)
  (#any-of? @_tag "extends" "from" "import" "include" "load" "use")
  (#any-of? @keyword.control.import "as" "context" "from" "ignore" "import" "missing" "only" "with" "without"))

((body_statement
  name: (tag_name) @_tag
  (identifier) @keyword.control.import)
  (#eq? @_tag "embed")
  (#any-of? @keyword.control.import "ignore" "missing" "only" "with"))

; {% import "a" as b %}
((tag
  name: (tag_name) @_tag
  (identifier) @_as
  .
  (identifier) @namespace)
  (#any-of? @_tag "import")
  (#eq? @_as "as"))

; Literals
(string) @string

((tag
  name: (tag_name) @_tag
  (string) @string.special.path)
  (#any-of? @_tag "extends" "from" "import" "include" "use"))

((body_statement
  name: (tag_name) @_tag
  .
  (string) @string.special.path)
  (#eq? @_tag "embed"))

(interpolation) @none

(escape_sequence) @constant.character.escape

(regex) @string.regexp

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(none) @constant.builtin

(comment) @comment.block

; Signs
[
  "for"
  "in"
  "recursive"
  "reversed"
] @keyword.control.repeat

[
  "else"
  "if"
] @keyword.control.conditional

[
  "required"
  "scoped"
] @keyword.storage.modifier

[
  "and"
  "b-and"
  "b-or"
  "b-xor"
  "ends"
  "every"
  "has"
  "is"
  "matches"
  "not"
  "or"
  "some"
  "starts"
  "with"
  "xor"
] @keyword.operator

(binary_expression
  "in" @keyword.operator)

[
  "!="
  "!=="
  "%"
  "*"
  "**"
  "+"
  "-"
  "..."
  ".."
  "/"
  "//"
  "<"
  "<="
  "<=>"
  "="
  "=="
  "==="
  "=>"
  ">"
  ">="
  "?"
  "?:"
  "??"
  "|"
  "~"
] @operator

[
  ","
  "."
  "::"
  ":"
  "?."
  "@"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

(pair
  "?:" @punctuation.delimiter)

[
  "("
  ")"
  "?["
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "%}"
  "+%}"
  "+}}"
  "-%}"
  "-}}"
  "{%"
  "{{"
  "{{+"
  "{{-"
  "{{~"
  "}}"
  "~%}"
  "~}}"
  "#{"
] @punctuation.special

(interpolation
  "}" @punctuation.special)
