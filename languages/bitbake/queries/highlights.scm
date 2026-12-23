; Variables, their overrides (A:append) and their flags (A[doc])
(identifier) @variable

(override
  [
    "append"
    "prepend"
    "remove"
    (identifier)
  ] @keyword.storage.modifier)

(expansion
  ":"
  .
  (identifier) @keyword.storage.modifier)

(flag_name) @attribute

[
  "+="
  ".="
  ":="
  "="
  "=+"
  "=."
  "?="
  "??="
] @operator

(string) @string

(boolean) @constant.builtin.boolean

[
  "${"
  "${@"
] @punctuation.special

(expansion
  "}" @punctuation.special)

(inline_python
  "}" @punctuation.special)

(shell
  "}" @punctuation.special)

":" @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(function_definition
  [
    "{"
    "}"
  ] @punctuation.bracket)

(python_function
  [
    "{"
    "}"
  ] @punctuation.bracket)

; Tasks
[
  (addhandler_statement
    (name
      (identifier) @function))
  (addtask_statement
    (name
      (identifier) @function))
  (deltask_statement
    (name
      (identifier) @function))
  (export_functions_statement
    (name
      (identifier) @function))
  (function_definition
    name: (name
      (identifier) @function))
  (python_function
    name: (name
      (identifier) @function))
  (python_definition
    name: (identifier) @function)
]

[
  "def"
  "python"
] @keyword.function

[
  "EXPORT_FUNCTIONS"
  "addhandler"
  "addtask"
  "after"
  "before"
  "deltask"
  "unset"
] @keyword

[
  "export"
  "fakeroot"
] @keyword.storage.modifier

; Files and classes
[
  "addfragments"
  "addpylib"
  "include"
  "include_all"
  "inherit"
  "inherit_defer"
  "require"
] @keyword.control.import

(inherit_directive
  (name
    (identifier) @namespace))

(addpylib_statement
  (name
    (identifier) @namespace)
  .)

(path
  (name
    (identifier) @string.special.path))

(addfragments_statement
  "addfragments"
  .
  (name
    (identifier) @string.special.path))

(addpylib_statement
  "addpylib"
  .
  (name
    (identifier) @string.special.path))

(comment) @comment.line
