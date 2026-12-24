; inherits: html

; `<extend>` and `<super>` end where they start
((element
  (start_tag
    (tag_name) @_tag)
  .) @extend.prevent-once
  (#any-of? @_tag "extend" "super"))
