; inherits: ecma,_typescript

; Glimmer's grammar of TypeScript doesn't read these yet

[
  "defer"
  "source"
] @keyword.control.import

(type_parameter
  [
    "const"
    "in"
    "out"
  ] @keyword.storage.modifier)
