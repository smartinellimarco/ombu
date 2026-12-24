; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment")
  (#set! injection.include-children))

; ffi.cdef [[ ... ]]
((function_call
  name: [
    (identifier) @_name
    (dot_index_expression
      field: (identifier) @_name)
  ]
  arguments: (arguments
    (string
      content: (string_content) @injection.content)))
  (#eq? @_name "cdef")
  (#set! injection.language "c"))

; string.match(text, "%d+")
((function_call
  name: (dot_index_expression
    table: (identifier) @_table
    field: (identifier) @_name)
  arguments: (arguments
    .
    (_)
    .
    (string
      content: (string_content) @injection.content)))
  (#eq? @_table "string")
  (#any-of? @_name "find" "match" "gmatch" "gsub")
  (#set! injection.language "luap")
  (#set! injection.include-children))

; text:match("%d+")
((function_call
  name: (method_index_expression
    method: (identifier) @_name)
  arguments: (arguments
    .
    (string
      content: (string_content) @injection.content)))
  (#any-of? @_name "find" "match" "gmatch" "gsub")
  (#set! injection.language "luap")
  (#set! injection.include-children))

; string.format("%d", n)
((function_call
  name: (dot_index_expression
    table: (identifier) @_table
    field: (identifier) @_name)
  arguments: (arguments
    .
    (string
      content: (string_content) @injection.content)))
  (#eq? @_table "string")
  (#eq? @_name "format")
  (#set! injection.language "lua-format-string"))

; ("%d"):format(n)
((function_call
  name: (method_index_expression
    table: (parenthesized_expression
      (string
        content: (string_content) @injection.content))
    method: (identifier) @_name))
  (#eq? @_name "format")
  (#set! injection.language "lua-format-string"))

; Neovim's api
((function_call
  name: (_) @_name
  arguments: (arguments
    .
    (string
      content: (string_content) @injection.content)))
  (#any-of? @_name "vim.cmd" "vim.api.nvim_command" "vim.api.nvim_exec2")
  (#set! injection.language "vim"))

((function_call
  name: (_) @_name
  arguments: (arguments
    (table_constructor
      (field
        name: (identifier) @_field
        value: (string
          content: (string_content) @injection.content)))))
  (#eq? @_name "vim.api.nvim_create_autocmd")
  (#eq? @_field "command")
  (#set! injection.language "vim"))

((function_call
  name: (_) @_name
  arguments: (arguments
    (string
      content: (string_content) @injection.content)
    .))
  (#any-of? @_name "vim.treesitter.query.set" "vim.treesitter.query.parse")
  (#set! injection.language "tsq"))

; ---@param a string
((comment
  content: (comment_content) @injection.content)
  (#match? @injection.content "^-\\s*(@[A-Za-z]|\\|[>+]?[\\s\"'`])")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "luadoc"))

; --[[@as string]]
((comment
  content: (comment_content) @injection.content)
  (#match? @injection.content "^@[a-z]")
  (#set! injection.language "luadoc"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
