[
  (angle_group)
  (dictionary)
  (group)
  (list)
  (metadata)
  (region)
] @indent

[
  ")"
  "]"
  "}"
  "#-}"
] @outdent

(angle_group
  ">" @outdent)

; What a function takes goes one level further in than what it does
(operation
  name: (operation_name) @_name
  (group) @indent.always
  (#match? @_name "(func|sequence)$"))

; What follows the first one on the line of the bracket goes below it
([
  (dictionary
    .
    (_) @anchor)
  (group
    .
    (_) @anchor)
  (list
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; The labels go where the `{` of their region is
(block
  label: (block_name) @outdent)
