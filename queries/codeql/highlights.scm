; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(simpleId) @variable

(varName) @variable

(varDecl
  (varName) @variable.parameter)

(field
  (varDecl
    (varName) @variable.other.member))

; Modules
(importModuleExpr
  qualName: (simpleId) @namespace)

(moduleExpr
  (simpleId) @namespace)

(moduleName) @namespace

; Types
(className) @type

(dbtype) @type

(primitiveType) @type.builtin

(datatypeBranch
  name: (className) @type.enum.variant)

(prefix_cast
  (typeExpr
    (className) @type))

; Predicates
(predicateName) @function

(memberPredicate
  name: (predicateName) @function.method)

(qualifiedRhs
  name: (predicateName) @function.method)

(aritylessPredicateExpr
  (literalId) @function)

(charpred
  (className) @constructor)

(aggId) @function.builtin

(annotName) @attribute

(annotArg
  (simpleId) @attribute)

(closure) @operator

; Literals
(string) @string

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (result)
  (super)
  (this)
] @variable.builtin

(underscore) @variable.builtin

; Keywords
[
  "class"
  "module"
  "newtype"
] @keyword.storage.type

(predicate) @keyword.function

[
  "extends"
  "implements"
  "instanceof"
] @keyword

[
  "as"
  "import"
] @keyword.control.import

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

[
  "from"
  "select"
  "where"
] @keyword.control

[
  "by"
  "order"
  (direction)
] @keyword

[
  "and"
  "implies"
  "in"
  "not"
  "or"
] @keyword.operator

(quantifier) @keyword.operator

; Signs
[
  (addop)
  (compop)
  (mulop)
  (unop)
  "="
  ".."
] @operator

[
  ","
  "."
  "::"
  ";"
  "|"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(line_comment) @comment.line

(block_comment) @comment.block

(qldoc) @comment.block.documentation
