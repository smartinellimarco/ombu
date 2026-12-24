(identifier) @variable

; Rules
(rule_definition
  name: (identifier) @type)

(tags
  (identifier) @label)

(rule_names) @type

(meta_definition
  key: (identifier) @variable.other.member)

[
  (string_count)
  (string_identifier)
] @variable.parameter

(field_expression
  name: (identifier) @variable.other.member)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_expression
    name: (identifier) @function.method))

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin "^u?int(8|16|32)(be)?$"))

; The modules of YARA
((field_expression
  value: (identifier) @namespace)
  (#any-of? @namespace
    "console" "cuckoo" "dex" "dotnet" "elf" "hash" "lnk" "macho" "magic" "math" "pe" "string" "time"
    "vt"))

(for_expression
  name: (identifier) @variable.parameter)

(declaration
  name: (identifier) @variable.parameter)

; Keywords
"rule" @keyword.storage.type

[
  "global"
  "private"
] @keyword.storage.modifier

[
  "import"
  "include"
] @keyword.control.import

[
  "condition"
  "meta"
  "strings"
] @markup.heading

"for" @keyword.control.repeat

[
  "and"
  "at"
  "contains"
  "defined"
  "endswith"
  "icontains"
  "iendswith"
  "iequals"
  "in"
  "istartswith"
  "matches"
  "not"
  "of"
  "or"
  "startswith"
  "with"
  (quantifier)
] @keyword.operator

[
  "entrypoint"
  "filesize"
  "them"
] @variable.builtin

(modifier
  [
    "ascii"
    "base64"
    "base64wide"
    "fullword"
    "nocase"
    "private"
    "wide"
    "xor"
  ] @keyword.storage.modifier)

; Literals
(string) @string

(import_statement
  (string) @namespace)

(include_statement
  (string) @string.special.path)

(regex) @string.regexp

(flags) @keyword.storage.modifier

(escape_sequence) @constant.character.escape

(hex_byte) @constant.numeric.integer

(hex_wildcard) @operator

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(unit) @type

(boolean) @constant.builtin.boolean

; Signs
[
  "!="
  "%"
  "&"
  "*"
  "+"
  "-"
  ".."
  "<"
  "<<"
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  "\\"
  "^"
  "|"
  "~"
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

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
