[
  (block_append)
  (block_definition)
  (block_prepend)
  (case)
  (comment)
  (conditional)
  (each)
  (filter)
  (mixin_definition)
  (mixin_use)
  (tag)
  (unbuffered_code)
  (when)
  (while)
] @indent @extend

[
  (arguments)
  (attributes)
  (parameters)
] @indent

")" @outdent

; What has its text or its code on its line has nothing below
([
  (mixin_use
    [
      (buffered_code)
      (content)
      (unescaped_buffered_code)
    ])
  (tag
    [
      (buffered_code)
      (content)
      (mustache)
      (unescaped_buffered_code)
    ])
  (tag
    (_)
    (interpolation))
  (unbuffered_code
    (javascript))
] @extend.prevent-once
  (#one-line? @extend.prevent-once))

((comment) @extend.prevent-once
  (#one-line? @extend.prevent-once)
  (#match? @extend.prevent-once "^//-? *[^ -]"))

(filter
  (content)) @extend.prevent-once
