-- TODO
   ^^^^ @comment
string.format("%d", 1)
               ^^ @lua_format_string
s:match("%a+")
         ^^ @luap
string.gsub(s, "%s", "")
                ^^ @luap
