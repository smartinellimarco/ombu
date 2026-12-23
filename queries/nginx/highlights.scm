; From Helix (MPL-2.0).

; A block opens a context, the rest are settings
(simple_directive
  name: (directive) @variable.other.member)

(block_directive
  name: (directive) @keyword)

((block_directive
  name: (directive) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "if"))

((simple_directive
  name: (directive) @keyword.control.import)
  (#any-of? @keyword.control.import "include" "load_module"))

((simple_directive
  name: (directive) @keyword.control.return)
  (#eq? @keyword.control.return "return"))

((simple_directive
  name: (directive) @keyword.control)
  (#any-of? @keyword.control "break" "rewrite"))

((simple_directive
  name: (directive) @keyword.storage.type)
  (#eq? @keyword.storage.type "set"))

[
  "access_by_lua_block"
  "balancer_by_lua_block"
  "body_filter_by_lua_block"
  "content_by_lua_block"
  "header_filter_by_lua_block"
  "log_by_lua_block"
  "rewrite_by_lua_block"
] @keyword

; Values
(generic) @string

((simple_directive
  name: (directive) @_name
  (param
    (generic) @string.special.path))
  (#any-of? @_name "include"
    "load_module" "root" "alias" "error_log" "access_log" "pid" "ssl_certificate" "ssl_certificate_key"))

((generic) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "on" "off"))

((generic) @constant.builtin
  (#any-of? @constant.builtin "auto" "any"))

(string) @string

(variable) @variable

(uri
  (_) @markup.link.url)

(number) @constant.numeric.integer

[
  (ipv4)
  (metric)
] @constant.numeric

(regex) @string.regexp

(escaped_dot) @constant.character.escape

(modifier) @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

";" @punctuation.delimiter

(comment) @comment.line
