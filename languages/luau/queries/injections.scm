; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; string.match(text, "%d+")
((call_stmt
  invoked: (var
    table_name: (name) @_table
    (key
      field_name: (name) @_name))
  (arglist
    .
    (_)
    .
    (string) @injection.content))
  (#eq? @_table "string")
  (#any-of? @_name "find" "gmatch" "gsub" "match")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "luap"))

; text:match("%d+")
((call_stmt
  method_name: (name) @_name
  (arglist
    .
    (string) @injection.content))
  (#any-of? @_name "find" "gmatch" "gsub" "match")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "luap"))

; string.format("%d", n)
((call_stmt
  invoked: (var
    table_name: (name) @_table
    (key
      field_name: (name) @_name))
  (arglist
    .
    (string) @injection.content))
  (#eq? @_table "string")
  (#eq? @_name "format")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "lua-format-string"))

; ("%d"):format(n)
((call_stmt
  method_table: (exp_wrap
    (string) @injection.content)
  method_name: (name) @_name)
  (#eq? @_name "format")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "lua-format-string"))

; `\"` is a `"` in what is of another language
((simple_escape) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((simple_escape) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
