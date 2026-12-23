; From nvim-treesitter (Apache-2.0).

(TextDecl
  "xml" @keyword.directive)

(TextDecl
  [
    "encoding"
    "version"
  ] @attribute)

(TextDecl
  [
    "\""
    "'"
  ] @string)

(TextDecl
  [
    (EncName)
    (VersionNum)
  ] @string)

(conditionalSect
  [
    "IGNORE"
    "INCLUDE"
  ] @keyword.directive)

; Declarations
(elementdecl
  "ELEMENT" @keyword.directive)

(elementdecl
  (Name) @tag)

(contentspec
  (_
    (Name) @tag))

(AttlistDecl
  "ATTLIST" @keyword.directive)

(AttlistDecl
  (Name) @tag)

(AttDef
  (Name) @attribute)

(AttDef
  (Enumeration
    (Nmtoken) @constant))

(GEDecl
  "ENTITY" @keyword.directive)

(GEDecl
  (Name) @constant)

(GEDecl
  (EntityValue) @string)

(PEDecl
  "ENTITY" @keyword.directive)

(PEDecl
  "%" @operator)

(PEDecl
  (Name) @function.macro)

(PEDecl
  (EntityValue) @string)

(NDataDecl
  "NDATA" @keyword)

(NDataDecl
  (Name) @label)

(NotationDecl
  "NOTATION" @keyword.directive)

(NotationDecl
  (Name) @label)

(NotationType
  "NOTATION" @type.builtin)

(NotationType
  (Name) @label)

[
  (StringType)
  (TokenizedType)
  "#PCDATA"
] @type.builtin

[
  "#FIXED"
  "#IMPLIED"
  "#REQUIRED"
] @keyword.storage.modifier

[
  "ANY"
  "EMPTY"
] @constant.builtin

[
  "PUBLIC"
  "SYSTEM"
] @keyword

(PubidLiteral) @string.special

(SystemLiteral) @string

(SystemLiteral
  (URI) @string.special.url)

[
  "*"
  "+"
  "?"
  "|"
] @operator

; References and values
(AttValue) @string

[
  (CharRef)
  (EntityRef)
] @constant.character.escape

(PEReference) @function.macro

(PI) @keyword.directive

(Comment) @comment.block

[
  ","
  "="
] @punctuation.delimiter

[
  "("
  ")"
  "<!"
  "<!["
  "<?"
  ">"
  "?>"
  "["
  "]]>"
] @punctuation.bracket
