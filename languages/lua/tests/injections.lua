-- TODO: a comment
   ^ @comment
local m = ("a1"):match("%a%d")
                        ^^^^ @luap
local n = string.gsub(m, "^%s+", "")
                          ^^^^ @luap
local s = string.format("%5.2f", 1)
                         ^^^^^ @lua_format_string
local z = ("%d"):format(1)
            ^^ @lua_format_string
ffi.cdef [[
  int printf(const char *fmt, ...);
  ^^^ @c
]]
vim.cmd('set nowrap')
         ^^^ @vim
vim.treesitter.query.parse('lua', '(comment) @comment')
                             ^ @lua
                                   ^ @query
other('(comment)')
       ^ @lua
