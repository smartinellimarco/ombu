; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(blankIdentifier) @variable.builtin

[
  (moduleExpr)
  (outerExpr)
  (thisExpr)
] @variable.builtin

"super" @variable.builtin

; Members
[
  (classProperty
    (identifier) @variable.other.member)
  (objectProperty
    (identifier) @variable.other.member)
]

(qualifiedAccessExpr
  (identifier) @variable.other.member
  .)

(superAccessExpr
  (identifier) @variable.other.member
  .)

(parameterList
  (typedIdentifier
    (identifier) @variable.parameter))

(objectBodyParameters
  (typedIdentifier
    (identifier) @variable.parameter))

; Functions
(unqualifiedAccessExpr
  (identifier) @function
  .
  (argumentList))

((unqualifiedAccessExpr
  (identifier) @constructor
  .
  (argumentList))
  (#match? @constructor "^[A-Z]"))

(qualifiedAccessExpr
  (identifier) @function.method
  .
  (argumentList))

(superAccessExpr
  (identifier) @function.method
  .
  (argumentList))

(module
  (classMethod
    (methodHeader
      (identifier) @function)))

(classBody
  (classMethod
    (methodHeader
      (identifier) @function.method)))

(objectMethod
  (methodHeader
    (identifier) @function.method))

(pipeExpr
  "|>"
  .
  (unqualifiedAccessExpr
    (identifier) @function
    .))

; Types
(qualifiedIdentifier
  (identifier) @namespace)

(declaredType
  (qualifiedIdentifier
    (identifier) @type
    .))

(classExtendsClause
  (qualifiedIdentifier
    (identifier) @type
    .))

((declaredType
  (qualifiedIdentifier
    .
    (identifier) @type.builtin
    .))
  (#any-of? @type.builtin "Any"
    "Boolean" "Bytes" "Char" "Class" "Collection" "DataSize" "Duration" "Dynamic" "Float" "Function" "Int"
    "Int16" "Int32" "Int8" "List" "Listing" "Map" "Mapping" "Mixin" "Module" "Null" "Number" "Object"
    "Pair" "Regex" "Set" "String" "Typed" "UInt" "UInt16" "UInt32" "UInt8" "VarArgs"))

(newExpr
  (declaredType
    (qualifiedIdentifier
      (identifier) @constructor
      .)))

(clazz
  (identifier) @type)

(typeAlias
  (identifier) @type)

(typeParameter
  (identifier) @type.parameter)

[
  (moduleType)
  (nothingType)
  (thisType)
  (unknownType)
] @type.builtin

[
  (importClause
    (identifier) @namespace)
  (importGlobClause
    (identifier) @namespace)
]

(annotation
  "@" @attribute
  (qualifiedIdentifier
    (identifier) @attribute))

; Literals
[
  (mlStringLiteralExpr)
  (slStringLiteralExpr)
  (stringConstant)
] @string

[
  (extendsOrAmendsClause
    (stringConstant) @string.special.path)
  (importClause
    (stringConstant) @string.special.path)
  (importExpr
    (stringConstant) @string.special.path)
  (importGlobClause
    (stringConstant) @string.special.path)
]

[
  (escapeSequence)
  (mlStringContinuation)
] @constant.character.escape

(stringInterpolation) @none

(intLiteralExpr) @constant.numeric.integer

(floatLiteralExpr) @constant.numeric.float

[
  (falseLiteralExpr)
  (trueLiteralExpr)
] @constant.builtin.boolean

(nullLiteralExpr) @constant.builtin

(lineComment) @comment.line

(blockComment) @comment.block

(docComment) @comment.line.documentation

(shebangComment) @keyword.directive

; Keywords
[
  "class"
  "let"
  "module"
  "typealias"
] @keyword.storage.type

"function" @keyword.function

[
  (modifier)
  "abstract"
  "external"
  "hidden"
  "local"
  "open"
] @keyword.storage.modifier

[
  "amends"
  "extends"
  "import"
  "import*"
] @keyword.control.import

(classExtendsClause
  "extends" @keyword)

(importClause
  "as" @keyword.control.import)

(importGlobClause
  "as" @keyword.control.import)

[
  "else"
  "if"
  "when"
] @keyword.control.conditional

[
  "for"
  "in"
] @keyword.control.repeat

(letExpr
  "let" @keyword.storage.type)

[
  "is"
  "new"
] @keyword.operator

(typeCastExpr
  "as" @keyword.operator)

(moduleExpr
  "module" @variable.builtin)

[
  "read"
  "read*"
  "read?"
  "throw"
  "trace"
] @function.builtin

; Signs
[
  "!"
  "!!"
  "!="
  "%"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "->"
  "..."
  "...?"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "??"
  "|"
  "|>"
  "||"
  "~/"
] @operator

[
  ","
  "."
  ":"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "[["
  "]"
  "]]"
  "{"
  "}"
] @punctuation.bracket

(typeArgumentList
  [
    "<"
    ">"
  ] @punctuation.bracket)

(typeParameterList
  [
    "<"
    ">"
  ] @punctuation.bracket)

(stringInterpolation
  [
    "\\("
    "\\#("
    "\\##("
    "\\###("
    "\\####("
    "\\#####("
    "\\######("
    ")"
  ] @punctuation.special)
