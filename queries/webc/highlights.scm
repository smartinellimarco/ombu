; inherits: html
; What WebC reads and leaves out of the page
((attribute_name) @keyword.directive
  (#match? @keyword.directive "^(webc:|@(attributes|html|raw|text)$|:)"))
