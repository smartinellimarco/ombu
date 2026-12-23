; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(STag
  (Name) @tag)

(ETag
  (Name) @tag)

(EmptyElemTag
  (Name) @tag)

(Attribute
  (Name) @attribute)

(XMLDecl
  "xml" @keyword.directive)

(XMLDecl
  [
    "encoding"
    "standalone"
    "version"
  ] @attribute)

(XMLDecl
  [
    "\""
    "'"
  ] @string)

(XMLDecl
  [
    (EncName)
    (VersionNum)
    "no"
    "yes"
  ] @string)

(StyleSheetPI
  "xml-stylesheet" @keyword.directive)

(XmlModelPI
  "xml-model" @keyword.directive)

(PseudoAtt
  (Name) @attribute)

(PseudoAttValue) @string

(doctypedecl
  "DOCTYPE" @keyword.directive)

(doctypedecl
  (Name) @tag)

(CDSect
  [
    (CDStart)
    "]]>"
  ] @keyword.directive)

(CData) @markup.raw.block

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
  "/>"
  "<!"
  "<"
  "</"
  "<?"
  ">"
  "?>"
  "["
  "]"
] @punctuation.bracket

(EntityRef
  [
    "&"
    ";"
  ] @constant.character.escape)
