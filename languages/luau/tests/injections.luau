-- TODO
   ^^^^ @comment
string.format("%d", 1)
               ^^ @printf
s:match("%a+")
         ^^ @luap
string.gsub(s, "%s", "")
                ^^ @luap
