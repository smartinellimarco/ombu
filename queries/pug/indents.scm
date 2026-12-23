[
  (block_append)
  (block_definition)
  (block_prepend)
  (case)
  (conditional)
  (each)
  (filter)
  (mixin_definition)
  (mixin_use)
  (tag)
  (when)
  (while)
] @indent @extend

; A tag with its text on its line has nothing below
(tag
  [
    (buffered_code)
    (content)
    (unescaped_buffered_code)
  ]
  .) @extend.prevent-once
