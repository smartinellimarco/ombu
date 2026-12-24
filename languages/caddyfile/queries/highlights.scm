; inherits: _caddyfile

(import
  name: _ @keyword.control.import)

((import
  .
  (directive_name)
  .
  (argument) @function)
  (#not-match? @function "[/*.]"))

((import
  .
  (directive_name)
  .
  (argument) @string.special.path)
  (#match? @string.special.path "[/*.]"))

; Sites, snippets and named routes
(site_address) @markup.heading

[
  (route_name)
  (snippet_name)
] @function

"," @punctuation.delimiter
