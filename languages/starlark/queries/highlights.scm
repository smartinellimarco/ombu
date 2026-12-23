; inherits: python
((call
  function: (identifier) @keyword.control.import)
  (#eq? @keyword.control.import "load"))

((call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "all"
    "any" "bool" "bytes" "depset" "dict" "dir" "enumerate" "fail" "float" "getattr" "hasattr" "hash" "int"
    "len" "list" "max" "min" "print" "provider" "range" "repr" "reversed" "rule" "select" "set" "sorted"
    "str" "struct" "tuple" "type" "zip"))

((call
  function: (identifier) @_function
  arguments: (argument_list
    (keyword_argument
      name: (identifier) @variable.other.member)))
  (#eq? @_function "struct"))
