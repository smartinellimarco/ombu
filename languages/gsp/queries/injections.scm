; inherits: _pages

([
  (ERROR
    "<%" @_before
    .
    (code) @injection.content)
  (scriptlet
    (code) @injection.content)
]
  (#set! injection.combined)
  (#set! injection.language "groovy"))

([
  (declaration
    (code) @injection.content)
  (ERROR
    "<%=" @_before
    .
    (code) @injection.content)
  (output
    (code) @injection.content)
]
  (#set! injection.language "groovy"))

((expression) @injection.content
  (#set! injection.language "groovy"))

(interpolation) @injection.word

; These are Groovy with no `${}` too: <g:if test="a == b">, <g:link params="[a: 1]">
((_
  (tag_name) @_tag
  (attribute
    (attribute_name) @_name
    (quoted_attribute_value
      .
      _
      .
      (attribute_value) @injection.content
      .
      _
      .)))
  (#match? @_tag "^g:(collect|each|else|elseif|findAll|grep|if|unless|while)$")
  (#any-of? @_name "expr" "in" "test")
  (#set! injection.language "groovy"))

((attribute
  (quoted_attribute_value
    .
    _
    .
    (attribute_value) @injection.content
    .
    _
    .))
  (#match? @injection.content "^\\[.*\\]$")
  (#set! injection.language "groovy"))
