; Tasks, and what goes on in more lines
[
  (function_definition)
  (python_function)
  (string)
] @indent

[
  (addtask_statement)
  (inherit_directive)
] @indent

(function_definition
  "}" @outdent)

(python_function
  "}" @outdent)

(string
  [
    "\""
    "'"
  ] @outdent
  .)
