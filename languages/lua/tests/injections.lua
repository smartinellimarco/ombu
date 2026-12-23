-- TODO: a comment
^^^^^^^^^^^^^^^^^^ @comment
local m = ("a1"):match("%a%d")
^^^^^^^^^^^^^^^^^^^^^^^^ @lua
                        ^^^^ @luap
                            ^^ @lua
local n = string.gsub(m, "^%s+", "")
^^^^^^^^^^^^^^^^^^^^^^^^^^ @lua
                          ^^^^ @luap
                              ^^^^^^ @lua
local s = string.format("%5.2f", 1)
^^^^^^^^^^^^^^^^^^^^^^^^^ @lua
                         ^^^^^ @lua_format_string
                              ^^^^^ @lua
local z = ("%d"):format(1)
^^^^^^^^^^^^ @lua
            ^^ @lua_format_string
              ^^^^^^^^^^^^ @lua
ffi.cdef [[
^^^^^^^^^^^ @lua
  int printf(const char *fmt, ...);
  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @c
]]
^^ @lua
vim.cmd('set nowrap')
^^^^^^^^^ @lua
         ^^^^^^^^^^ @vim
                   ^^ @lua
vim.treesitter.query.parse('lua', '(comment) @comment')
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @lua
                                   ^^^^^^^^^^^^^^^^^^ @query
                                                     ^^ @lua
other('(comment)')
^^^^^^^^^^^^^^^^^^ @lua
---@param a string the one
^^^ @comment
   ^^^^^^^^^^^^^^^^^^^^^^^ @luadoc
local function f(a) end
^^^^^^^^^^^^^^^^^^^^^^^ @lua
local b = a --[[@as string]]
^^^^^^^^^^^^ @lua
            ^^^^ @comment
                ^^^^^^^^^^ @luadoc
                          ^^ @comment
