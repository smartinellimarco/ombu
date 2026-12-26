; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable) @variable

; Types and modules
(name) @type

((name) @type.builtin
  (#any-of? @type.builtin "Bool"
    "Char" "Double" "Either" "Float" "IO" "Int" "Integer" "Maybe" "Ordering" "Rational" "String" "Word"))

(star) @type.builtin

(type/variable) @type.parameter

(type_params
  (type_param/variable) @type.parameter)

(type_params
  (type_param/parens
    (annotated
      (type_param/variable) @type.parameter)))

(quantified_variables
  (type_param/variable) @type.parameter)

(module
  (module_id) @namespace)

(constructor) @type.enum.variant

((constructor) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "True" "False"))

; Members and parameters
(field_name
  (variable) @variable.other.member)

(projection_selector
  (variable) @variable.other.member)

(import_name
  (name)
  .
  (children
    (variable) @variable.other.member))

(patterns
  (pattern/variable) @variable.parameter)

(proc
  pattern: (variable) @variable.parameter)

(function
  (infix
    [
      left_operand: (pattern/variable)
      right_operand: (pattern/variable)
    ] @variable.parameter))

(pattern/wildcard) @variable.builtin

(implicit_variable) @variable.parameter

; Functions
(function
  name: (variable) @function)

(bind
  name: (variable) @function
  match: (match
    expression: [
      (lambda)
      (lambda_case)
    ]))

(bind
  name: (variable) @function
  match: (match
    expression: (infix
      operator: (operator) @_operator))
  (#any-of? @_operator "." ">>>" "***" ">=>" "<=<"))

((signature
  name: (variable) @function)
  .
  (decl/function))

(signature
  name: (variable) @function
  type: (function))

(signature
  name: (variable) @function
  type: (context
    type: (function)))

(signature
  name: (variable) @function
  type: (forall
    type: (function)))

(signature
  names: (binding_list
    (variable) @function)
  type: (function))

(import_name
  (variable) @function)

(export
  variable: (variable) @function)

(apply
  .
  [
    (expression/variable) @function
    (expression/qualified
      id: (variable) @function)
  ])

(view_pattern
  expression: [
    (expression/variable) @function
    (expression/qualified
      id: (variable) @function)
  ])

(infix_id
  [
    (variable) @function
    (qualified
      id: (variable) @function)
  ])

(infix
  .
  [
    (expression/variable) @function
    (expression/qualified
      id: (variable) @function)
  ]
  .
  (operator) @_operator
  (#any-of? @_operator "$" "<$>" ">>=" "=<<" "." ">>>" "***" ">=>" "<=<"))

(infix
  (infix
    right_operand: [
      (expression/variable) @function
      (expression/qualified
        id: (variable) @function)
    ])
  .
  (operator) @_operator
  (#any-of? @_operator "$" "<$>" ">>=" "=<<" "." ">>>" "***" ">=>" "<=<"))

(infix
  (operator) @_operator
  .
  [
    (expression/variable) @function
    (expression/qualified
      id: (variable) @function)
  ]
  (#any-of? @_operator "." ">>>" "***" ">=>" "<=<"))

(infix
  (operator) @_operator
  .
  (infix
    .
    [
      (expression/variable) @function
      (expression/qualified
        id: (variable) @function)
    ])
  (#any-of? @_operator "." ">>>" "***" ">=>" "<=<"))

(quoter
  [
    (variable) @function.macro
    (qualified
      id: (variable) @function.macro)
  ])

((variable) @constant.builtin.boolean
  (#eq? @constant.builtin.boolean "otherwise"))

((variable) @keyword.control.exception
  (#any-of? @keyword.control.exception "bracket"
    "bracket_" "bracketOnError" "catch" "catches" "catchJust" "error" "fail" "finally" "handle"
    "handleJust" "ioError" "mask" "mask_" "onException" "throw" "throwError" "throwIO" "throwTo" "try"
    "tryAny" "tryJust" "undefined" "uninterruptibleMask" "uninterruptibleMask_"))

; Literals
(string) @string

(quasiquote_body) @string

(char) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (expression/unit)
  (pattern/unit)
  (empty_list)
] @constant.builtin

(label) @string.special.symbol

[
  (entity)
  (import_package)
] @string

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^\\{-"))

(haddock) @comment.line.documentation

((haddock) @comment.block.documentation
  (#match? @comment.block.documentation "^\\{-"))

[
  (cpp)
  (pragma)
] @keyword.directive

; Keywords
[
  "anyclass"
  "as"
  "by"
  "deriving"
  "do"
  "export"
  "forall"
  "foreign"
  "group"
  "hiding"
  "in"
  "let"
  "mdo"
  "proc"
  "quote"
  "rec"
  "role"
  "safe"
  "splice"
  "stock"
  "using"
  "via"
  "where"
  "∀"
  (calling_convention)
  (namespace)
  (safety)
  (type_role)
] @keyword

[
  "class"
  "data"
  "default"
  "family"
  "infix"
  "infixl"
  "infixr"
  "instance"
  "module"
  "newtype"
  "pattern"
  "type"
] @keyword.storage.type

[
  "case"
  "cases"
  "else"
  "if"
  "of"
  "then"
] @keyword.control.conditional

[
  "import"
  "qualified"
] @keyword.control.import

(foreign_import
  "import" @keyword)

; Signs
[
  "!"
  "#"
  "%"
  "*"
  "-"
  "->"
  "->."
  "."
  ".."
  "::"
  "<-"
  "="
  "=>"
  "@"
  "\\"
  "`"
  "|"
  "~"
  "←"
  "→"
  "⇒"
  "∷"
  "⊸"
  "★"
  (all_names)
  (constructor_operator)
  (operator)
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "⟦"
  "⟧"
] @punctuation.bracket

[
  "(#"
  "#)"
] @punctuation.bracket

(quasiquote
  [
    "["
    "|"
    "|]"
  ] @punctuation.special)

(quote
  [
    "["
    "|]"
  ] @punctuation.special)

(quote
  quoter: [
    "d"
    "e"
    "p"
    "t"
  ] @function.macro)

(typed_quote
  "||]" @punctuation.special)

(th_quoted_name
  [
    "'"
    "''"
  ] @punctuation.special)

(promoted
  "'" @punctuation.special)

(splice
  [
    "$"
    "$$"
  ] @punctuation.special)
