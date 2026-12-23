; page.10.value
(path
  (identifier) @variable.other.member)

((path
  .
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin
    "config" "lib" "module" "mod" "options" "page" "plugin" "RTE" "TCEFORM" "TCEMAIN" "tt_content"))

; Values
(text) @string

; page.10 = TEXT
((assignment
  value: (value
    .
    (text) @type
    .))
  (#match? @type
    "^(CASE|COA|COA_INT|CONTENT|EXTBASEPLUGIN|FILES|FLUIDTEMPLATE|HMENU|IMAGE|IMG_RESOURCE|LOAD_REGISTER|PAGE|PAGEVIEW|RECORDS|RESTORE_REGISTER|SVG|TEXT|TMENU|USER|USER_INT)$"))

((assignment
  value: (value
    .
    (text) @constant.numeric.integer
    .))
  (#match? @constant.numeric.integer "^-?[0-9]+$"))

((assignment
  value: (value
    .
    (text) @constant.numeric.float
    .))
  (#match? @constant.numeric.float "^-?[0-9]+[.][0-9]+$"))

((assignment
  value: (value
    .
    (text) @constant.builtin.boolean
    .))
  (#any-of? @constant.builtin.boolean "false" "true"))

(arguments
  (text) @string)

(function_name) @function

((function_name) @function.builtin
  (#any-of? @function.builtin
    "addToList" "appendString" "getEnv" "prependString" "removeFromList" "removeString" "replaceString"
    "reverseList" "sortList" "uniqueList"))

; {$page.title}
(constant
  (identifier) @variable)

(constant
  [
    "$"
    "{$"
  ] @punctuation.special)

; Conditions
(name) @variable

((name) @variable.builtin
  (#any-of? @variable.builtin
    "applicationContext" "backend" "context" "date" "features" "frontend" "page" "request" "site"
    "siteLanguage" "tree" "typo3" "workspace"))

(member_expression
  property: (name) @variable.other.member)

(pair
  key: (name) @variable.other.member)

(call
  function: (name) @function)

((call
  function: (name) @function.builtin)
  (#any-of? @function.builtin
    "compatVersion" "constant" "date" "feature" "getTSFE" "ip" "like" "loginUser" "session" "site"
    "siteLanguage" "siteSetting" "traverse" "usergroup"))

(call
  function: (member_expression
    property: (name) @function.method))

(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
"@import" @keyword.control.import

[
  "<INCLUDE_TYPOSCRIPT:"
  (include
    ">")
] @keyword.control.import

(attribute) @attribute

[
  (import
    path: (string) @string.special.path)
  (include
    (string) @string.special.path)
]

[
  "else"
  "end"
  "global"
] @keyword.control.conditional

[
  "and"
  "contains"
  "ends with"
  "in"
  "matches"
  "not"
  "not in"
  "or"
  "starts with"
  "xor"
] @keyword.operator

[
  "!"
  "!="
  "!=="
  "%"
  "&"
  "&&"
  "*"
  "**"
  "+"
  "-"
  ".."
  "/"
  ":="
  "<"
  "<<"
  "<="
  "="
  "=<"
  "=="
  "==="
  ">"
  ">="
  ">>"
  "?"
  "?:"
  "??"
  "^"
  "|"
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; The bracket of a constant goes with its `{$`.
(constant
  "}" @punctuation.special)

(condition
  [
    "["
    "]"
  ] @keyword.control.conditional)

(else_clause
  [
    "["
    "]"
  ] @keyword.control.conditional)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
