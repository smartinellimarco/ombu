[
  "%>"
  "<%"
  "<%/"
  "<%="
  "<%|"
] @punctuation.special

(quoted_directive
  [
    "%>"
    "<%%"
    "<%%="
  ] @constant.character.escape)

(comment) @comment.block
