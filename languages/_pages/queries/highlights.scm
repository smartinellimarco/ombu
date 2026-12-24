[
  "%>"
  "<%"
  "<%="
  "<%@"
] @punctuation.special

(directive_name) @keyword.directive

(tag_name) @tag

((tag_name) @keyword.control.conditional
  (#any-of? @keyword.control.conditional
    "c:choose" "c:if" "c:otherwise" "c:when" "g:else" "g:elseif" "g:if" "g:unless"))

((tag_name) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "c:forEach" "c:forTokens" "g:collect" "g:each" "g:findAll" "g:grep" "g:while"))

(attribute_name) @attribute

(attribute_value) @string

(quoted_attribute_value
  [
    "\""
    "'"
  ] @string)

"=" @operator

[
  "/>"
  "<"
  "</"
  ">"
] @punctuation.bracket

(comment) @comment.block

(escape) @constant.character.escape
