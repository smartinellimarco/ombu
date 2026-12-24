; A block opens a context, the rest are settings
(directive
  name: (_) @variable.other.member)

[
  (block_directive
    name: (name) @keyword)
  (location_directive
    name: (name) @keyword)
  (lua_directive
    name: (name) @keyword)
  (map_directive
    name: (name) @keyword)
]

(if_directive
  name: (name) @keyword.control.conditional)

(rewrite_directive
  name: (name) @keyword.control)

((directive
  name: (name) @keyword.control.import)
  (#any-of? @keyword.control.import "include" "js_import" "load_module" "perl_modules" "perl_require"))

((directive
  name: (name) @keyword.control.return)
  (#eq? @keyword.control.return "return"))

((directive
  name: (name) @keyword.control)
  (#eq? @keyword.control "break"))

((directive
  name: (name) @keyword.storage.type)
  (#eq? @keyword.storage.type "set"))

(default) @keyword

; max_fails=3
(attribute
  name: (name) @attribute
  "=" @operator)

; Values
[
  (string)
  (word)
] @string

((word) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "off" "on"))

((word) @constant.builtin
  (#any-of? @constant.builtin "any" "auto"))

((word) @string.special.path
  (#match? @string.special.path "^/"))

((directive
  name: (name) @_name
  (word) @string.special.path)
  (#any-of? @_name
    "access_log" "alias" "error_log" "include" "load_module" "pid" "root" "ssl_certificate"
    "ssl_certificate_key")
  (#match? @string.special.path "[/.]"))

((word) @string.special.url
  (#match? @string.special.url "^([a-z][a-z0-9+.-]*://|unix:)"))

; location @a { … } and error_page 404 = @a
((word) @label
  (#match? @label "^=?@"))

(variable) @variable

((number) @constant.numeric
  (#match? @constant.numeric "[^0-9]"))

((number) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

(address) @constant.numeric

(escape_sequence) @constant.character.escape

(pattern) @string.regexp

(regex
  [
    "~"
    "~*"
  ] @operator)

(regex
  [
    "\""
    "'"
  ] @string)

(location_directive
  modifier: _ @operator)

(_
  operator: _ @operator)

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

";" @punctuation.delimiter

(comment) @comment.line
