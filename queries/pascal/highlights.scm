; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#match? @variable.builtin "(?i)^(result|self)$"))

; Types
(typeref
  (identifier) @type)

(typeref
  (typerefPtr
    (identifier) @type))

(typeref
  (typerefDot
    (identifier) @type))

(typeref
  (typerefTpl
    (identifier) @type))

(typerefArgs
  (identifier) @type)

((typeref
  (identifier) @type.builtin)
  (#match? @type.builtin "(?i)^(ansichar|ansistring|boolean|byte|bytebool|cardinal|char|comp|currency|double|extended|int64|integer|longbool|longint|longword|nativeint|nativeuint|pansichar|pbyte|pchar|pinteger|pointer|pwidechar|qword|real|shortint|shortstring|single|smallint|string|uint64|unicodestring|variant|widechar|widestring|word|wordbool)$"
))

(declString
  (kString) @type.builtin)

(declType
  name: (identifier) @type)

(declType
  name: (genericTpl
    entity: (identifier) @type))

(genericArg
  name: (identifier) @type.parameter)

(exceptionHandler
  exception: (typeref
    (identifier) @type))

(declEnumValue
  name: (identifier) @type.enum.variant)

(declConst
  name: (identifier) @constant)

; Members and parameters
(declField
  name: (identifier) @variable.other.member)

(declSection
  (declVars
    (declVar
      name: (identifier) @variable.other.member)))

(declProp
  name: (identifier) @variable.other.member)

(declProp
  getter: (identifier) @variable.other.member)

(declProp
  setter: (identifier) @variable.other.member)

(exprDot
  rhs: (identifier) @variable.other.member)

(recInitializerField
  name: (identifier) @variable.other.member)

(declArg
  name: (identifier) @variable.parameter)

; Functions: a statement that is only a name calls it
(declProc
  name: (identifier) @function)

(declProc
  name: (genericDot
    lhs: (identifier) @type))

(declProc
  name: (genericDot
    rhs: (identifier) @function.method))

(declProc
  name: (genericTpl
    entity: (identifier) @function))

(exprCall
  entity: (identifier) @function)

(exprCall
  entity: (exprDot
    rhs: (identifier) @function.method))

(exprCall
  entity: (exprTpl
    entity: (identifier) @function))

(statement
  (identifier) @function)

(statement
  (exprDot
    rhs: (identifier) @function.method))

(inherited
  (identifier) @function.method)

((exprCall
  entity: (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(abs|assert|assigned|chr|copy|dec|delete|dispose|exclude|fillchar|freemem|getmem|high|inc|include|insert|length|low|move|new|odd|ord|pos|pred|randomize|random|read|readln|reallocmem|round|setlength|sizeof|sqr|sqrt|str|succ|trunc|typeinfo|upcase|val|write|writeln)$"
))

((statement
  [
    (identifier) @keyword.control.return
    (exprCall
      entity: (identifier) @keyword.control.return)
  ])
  (#match? @keyword.control.return "(?i)^(exit)$"))

((statement
  (identifier) @keyword.control.repeat)
  (#match? @keyword.control.repeat "(?i)^(break|continue)$"))

; Modules
(moduleName
  (identifier) @namespace)

; Literals
(literalString) @string

(literalNumber) @constant.numeric

[
  (kFalse)
  (kTrue)
] @constant.builtin.boolean

(kNil) @constant.builtin

(guid) @string.special

(label
  (identifier) @label)

(declLabel
  name: (identifier) @label)

(goto
  (identifier) @label)

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

((comment) @comment.block
  (#match? @comment.block "^(\\{|\\(\\*)"))

(pp) @keyword.directive

(rttiAttributes) @attribute

; Keywords
[
  (kAbsolute)
  (kAsm)
  (kBegin)
  (kEnd)
  (kExports)
  (kFinalization)
  (kImplementation)
  (kImplements)
  (kInherited)
  (kInitialization)
  (kInterface)
  (kLabel)
  (kRead)
  (kWith)
  (kWrite)
] @keyword

[
  (kConstructor)
  (kDestructor)
  (kFunction)
  (kOperator)
  (kProcedure)
  (kReference)
] @keyword.function

[
  (kArray)
  (kClass)
  (kConst)
  (kDispInterface)
  (kFile)
  (kHelper)
  (kLibrary)
  (kObjccategory)
  (kObjcclass)
  (kObjcprotocol)
  (kObject)
  (kOf)
  (kProgram)
  (kProperty)
  (kRecord)
  (kResourcestring)
  (kSet)
  (kString)
  (kThreadvar)
  (kType)
  (kUnit)
  (kVar)
] @keyword.storage.type

(declIntf
  (kInterface) @keyword.storage.type)

(declString
  (kString) @type.builtin)

[
  (kConstref)
  (kDefault)
  (kGeneric)
  (kIndex)
  (kNodefault)
  (kOptional)
  (kOut)
  (kPacked)
  (kPrivate)
  (kProtected)
  (kPublic)
  (kPublished)
  (kRequired)
  (kSpecialize)
  (kStored)
  (kStrict)
  (procAttribute)
] @keyword.storage.modifier

(declArg
  (kConst) @keyword.storage.modifier)

(declArg
  (kVar) @keyword.storage.modifier)

(procAttribute
  (identifier) @string.special)

[
  (kAnd)
  (kAs)
  (kDiv)
  (kIn)
  (kIs)
  (kMod)
  (kNot)
  (kOr)
  (kShl)
  (kShr)
  (kXor)
] @keyword.operator

[
  (kCase)
  (kElse)
  (kIf)
  (kThen)
] @keyword.control.conditional

(case
  (kOf) @keyword.control.conditional)

[
  (kDo)
  (kDownto)
  (kFor)
  (kRepeat)
  (kTo)
  (kUntil)
  (kWhile)
] @keyword.control.repeat

(foreach
  (kIn) @keyword.control.repeat)

[
  (kExcept)
  (kFinally)
  (kOn)
  (kRaise)
  (kTry)
] @keyword.control.exception

(kGoto) @keyword.control

(kUses) @keyword.control.import

(case
  (kEnd) @keyword.control.conditional)

(try
  (kEnd) @keyword.control.exception)

(declClass
  (kEnd) @keyword.storage.type)

(declIntf
  (kEnd) @keyword.storage.type)

; Signs
[
  ".."
  (kAdd)
  (kAssign)
  (kAssignAdd)
  (kAssignDiv)
  (kAssignMul)
  (kAssignSub)
  (kAt)
  (kEq)
  (kFdiv)
  (kGt)
  (kGte)
  (kHat)
  (kLt)
  (kLte)
  (kMul)
  (kNeq)
  (kSub)
] @operator

[
  ","
  ":"
  ";"
  (kDot)
  (kEndDot)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket
