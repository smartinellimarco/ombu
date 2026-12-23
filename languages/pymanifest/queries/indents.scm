(command) @indent

(linebreak) @extend

((ERROR) @indent @extend
  (#match? @extend "\\\\\\s*$"))
