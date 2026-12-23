; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; string.match(text, "%d+")
((function_call
  called_object: (index
    (identifier) @_table
    key: (identifier) @_name)
  arguments: (arguments
    .
    (_)
    .
    (string
      content: (_) @injection.content)))
  (#eq? @_table "string")
  (#any-of? @_name "find" "gmatch" "gsub" "match")
  (#set! injection.include-children)
  (#set! injection.language "luap"))

; text:match("%d+")
((function_call
  called_object: (method_index
    key: (identifier) @_name)
  arguments: (arguments
    .
    (string
      content: (_) @injection.content)))
  (#any-of? @_name "find" "gmatch" "gsub" "match")
  (#set! injection.include-children)
  (#set! injection.language "luap"))

; ffi.cdef [[ int f(void); ]]
((function_call
  called_object: (index
    key: (identifier) @_name)
  arguments: (arguments
    .
    (string
      content: (_) @injection.content)))
  (#eq? @_name "cdef")
  (#set! injection.include-children)
  (#set! injection.language "c"))
