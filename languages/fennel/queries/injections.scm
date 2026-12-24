; From nvim-treesitter (Apache-2.0).

((comment_body) @injection.content
  (#set! injection.language "comment"))

((list
  call: (multi_symbol) @_call
  .
  item: (string
    (string_content) @injection.content))
  (#any-of? @_call "vim.api.nvim_command" "vim.api.nvim_exec2" "vim.cmd")
  (#set! injection.language "vim"))

((list
  call: (multi_symbol) @_call
  .
  item: (string
    (string_content) @injection.content))
  (#eq? @_call "ffi.cdef")
  (#set! injection.language "c"))

((list
  call: (multi_symbol) @_call
  .
  item: (_)
  .
  item: (_)
  .
  item: (string
    (string_content) @injection.content))
  (#eq? @_call "vim.treesitter.query.set")
  (#set! injection.language "tsq"))

((list
  call: (multi_symbol) @_call
  .
  item: (_)
  .
  item: (string
    (string_content) @injection.content))
  (#eq? @_call "vim.treesitter.query.parse")
  (#set! injection.language "tsq"))

((list
  call: (multi_symbol) @_call
  .
  item: (_)
  .
  item: (string
    (string_content) @injection.content))
  (#any-of? @_call "string.find" "string.gmatch" "string.gsub" "string.match")
  (#set! injection.language "luap"))

((list
  call: (multi_symbol) @_call
  .
  item: (string
    (string_content) @injection.content))
  (#eq? @_call "string.format")
  (#set! injection.language "lua-format-string"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
