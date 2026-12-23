; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Text
(heading
  "=" @markup.heading.marker) @markup.heading.1

(heading
  "==" @markup.heading.marker) @markup.heading.2

(heading
  "===" @markup.heading.marker) @markup.heading.3

(heading
  "====" @markup.heading.marker) @markup.heading.4

(heading
  "=====" @markup.heading.marker) @markup.heading.5

(heading
  "======" @markup.heading.marker) @markup.heading.6

(strong) @markup.bold

(emph) @markup.italic

(raw_span) @markup.raw.inline

(raw_blck) @markup.raw.block

(raw_blck
  lang: (ident) @label)

(item
  "-" @markup.list.unnumbered)

(term
  [
    "/"
    ":"
  ] @markup.list.unnumbered)

(term
  term: (text) @markup.bold)

(label) @label

(ref) @markup.link.label

(url) @markup.link.url

[
  (linebreak)
  (shorthand)
] @constant.character

(escape) @constant.character.escape

; Formulas
(math
  "$" @punctuation.special)

(letter) @variable

((ident) @constant
  (#has-ancestor? @constant "formula"))

(symbol) @operator

(align) @operator

(fraction
  "/" @operator)

(fac
  "!" @operator)

(attach
  [
    "^"
    "_"
  ] @operator)

; Code
(code
  "#" @punctuation.special)

(ident) @variable

((ident) @constant
  (#has-ancestor? @constant "formula"))

((ident) @variable.builtin
  (#eq? @variable.builtin "_"))

(call
  item: (ident) @function)

(field
  field: (ident) @variable.other.member)

(call
  item: (field
    field: (ident) @function.method))

(tagged
  field: (ident) @variable.other.member)

(call
  (group
    (tagged
      field: (ident) @variable.parameter)))

(lambda
  pattern: (ident) @variable.parameter)

(lambda
  pattern: (group
    (ident) @variable.parameter))

(lambda
  pattern: (group
    (tagged
      field: (ident) @variable.parameter)))

(let
  pattern: (call
    (group
      (ident) @variable.parameter)))

(let
  pattern: (call
    (group
      (elude
        (ident) @variable.parameter))))

(let
  pattern: (call
    item: (ident) @function))

(let
  pattern: (ident) @function
  value: (lambda))

((call
  item: (ident) @_link
  (content) @markup.link.text)
  (#eq? @_link "link"))

; Literals
(string) @string

(string
  (escape) @constant.character.escape)

((call
  item: (ident) @_link
  (group
    .
    (string) @markup.link.url))
  (#eq? @_link "link"))

((call
  item: (call
    item: (ident) @_link
    (group
      .
      (string) @markup.link.url))
  (content) @markup.link.text)
  (#eq? @_link "link"))

(number) @constant.numeric

(unit) @type

(bool) @constant.builtin.boolean

[
  (auto)
  (none)
] @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

; Keywords
(let
  "let" @keyword.storage.type)

(set
  "set" @keyword)

(show
  "show" @keyword)

(context
  "context" @keyword)

(branch
  [
    "else"
    "if"
  ] @keyword.control.conditional)

(set
  "if" @keyword.control.conditional)

(for
  [
    "for"
    "in"
  ] @keyword.control.repeat)

(while
  "while" @keyword.control.repeat)

(flow) @keyword.control.repeat

(return
  "return" @keyword.control.return)

(import
  "import" @keyword.control.import)

(as
  "as" @keyword.control.import)

(include
  "include" @keyword.control.import)

(and
  "and" @keyword.operator)

(in
  [
    "in"
    "not"
  ] @keyword.operator)

(not
  "not" @keyword.operator)

(or
  "or" @keyword.operator)

; Signs
(add
  "+" @operator)

(assign
  "assign" @operator)

(cmp
  [
    "!="
    "<"
    "<="
    "=="
    ">"
    ">="
  ] @operator)

(div
  "/" @operator)

(elude
  ".." @operator)

(lambda
  "=>" @operator)

(let
  "=" @operator)

(mul
  "*" @operator)

(sign
  [
    "+"
    "-"
  ] @operator)

(sub
  "-" @operator)

(wildcard) @operator

(field
  "." @punctuation.delimiter)

[
  ","
  ";"
] @punctuation.delimiter

(tagged
  ":" @punctuation.delimiter)

(import
  ":" @punctuation.delimiter)

(show
  ":" @punctuation.delimiter)

[
  "("
  ")"
  "{"
  "}"
  "["
  "]"
] @punctuation.bracket
