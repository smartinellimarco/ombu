(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#match? @variable.builtin "(?i)^(result|self)$"))

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#match? @type.builtin
    "(?i)^(ansichar|ansistring|boolean|byte|bytebool|cardinal|char|codepointer|comp|currency|double|extended|int64|integer|longbool|longint|longword|nativeint|nativeuint|olevariant|pansichar|pbyte|pchar|pinteger|pointer|ptrint|ptruint|pwidechar|qword|rawbytestring|real|shortint|shortstring|single|smallint|string|text|uint64|unicodechar|unicodestring|utf8string|variant|widechar|widestring|word|wordbool)$"))

(qualified_type
  scope: (type_identifier) @namespace)

(type_declaration
  name: (identifier) @type)

(type_parameter
  name: (identifier) @type.parameter)

(enum_value
  name: (identifier) @type.enum.variant)

(const_declaration
  name: (identifier) @constant)

(guid) @string.special

; Members and parameters
(field_declaration
  name: (identifier) @variable.other.member)

(property_declaration
  name: (identifier) @variable.other.member)

(accessor
  (identifier) @variable.other.member)

(field_constant
  name: (identifier) @variable.other.member)

(member_expression
  member: (identifier) @variable.other.member)

(parameter
  name: (identifier) @variable.parameter)

(named_argument
  name: (identifier) @variable.parameter)

; Procedures: a statement that is only a name calls it
[
  (procedure_declaration
    name: (identifier) @function)
  (procedure_definition
    name: (identifier) @function)
  (export
    name: (dotted_name) @function)
]

(procedure_declaration
  name: (generic_name
    name: (identifier) @function))

(procedure_definition
  name: (generic_name
    name: (identifier) @function))

(qualified_name
  scope: (identifier) @type)

(qualified_name
  scope: (generic_name
    name: (identifier) @type))

(qualified_name
  scope: (qualified_name
    name: (identifier) @type))

(qualified_name
  name: (identifier) @function.method)

(qualified_name
  scope: (qualified_name
    name: (identifier) @type))

(qualified_name
  name: (generic_name
    name: (identifier) @function.method))

(operator_name) @operator

(call_expression
  function: (identifier) @function)

(call_expression
  function: (member_expression
    member: (identifier) @function.method))

(call_expression
  function: (generic_expression
    name: (identifier) @function))

(call_expression
  function: (generic_expression
    name: (member_expression
      member: (identifier) @function.method)))

(expression_statement
  (identifier) @function)

(expression_statement
  (member_expression
    member: (identifier) @function.method))

(inherited
  name: (identifier) @function.method)

((call_expression
  function: (identifier) @type.builtin)
  (#match? @type.builtin
    "(?i)^(ansichar|ansistring|boolean|byte|cardinal|char|double|int64|integer|longint|longword|nativeint|nativeuint|pansichar|pbyte|pchar|pointer|ptrint|ptruint|pwidechar|qword|rawbytestring|single|smallint|string|uint64|unicodestring|utf8string|widechar|widestring|word)$"))

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin
    "(?i)^(abs|addr|assert|assigned|chr|concat|copy|dec|default|delete|dispose|exclude|fillchar|finalize|freeandnil|freemem|getmem|halt|hi|high|inc|include|initialize|insert|length|lo|low|move|new|odd|ord|pos|pred|randomize|random|read|readln|reallocmem|round|setlength|setstring|sizeof|sqr|sqrt|str|succ|swap|trunc|typeinfo|upcase|val|write|writeln)$"))

((expression_statement
  (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(halt|randomize|readln|writeln)$"))

(generic_expression
  name: (identifier) @type)

(call_expression
  function: (generic_expression
    name: (identifier) @function))

((expression_statement
  [
    (identifier) @keyword.control.return
    (call_expression
      function: (identifier) @keyword.control.return)
  ])
  (#match? @keyword.control.return "(?i)^exit$"))

((expression_statement
  (identifier) @keyword.control.repeat)
  (#match? @keyword.control.repeat "(?i)^(break|continue)$"))

; Modules
(unit_declaration
  name: (dotted_name
    (identifier) @namespace))

(used_unit
  name: (dotted_name
    (identifier) @namespace))

(used_unit
  path: (string) @string.special.path)

; Literals
(string) @string

[
  (character)
  (escape_sequence)
] @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9_]+(\\.|[eE][+-]?[0-9]+$)"))

(boolean) @constant.builtin.boolean

(nil) @constant.builtin

(labeled_statement
  label: _ @label)

(label_section
  [
    (identifier)
    (number)
  ] @label)

(goto_statement
  label: _ @label)

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///([^/]|$)"))

((comment) @comment.block
  (#match? @comment.block "^(\\{|\\(\\*)"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^(\\{\\*|\\{\\!|\\(\\*\\*)[^*]"))

(preproc_directive) @keyword.directive

(attribute_list
  [
    "["
    "]"
  ] @attribute)

(attribute
  (dotted_name
    (identifier) @attribute))

(attribute_call
  name: (dotted_name
    (identifier) @attribute))

; Keywords
[
  "absolute"
  "asm"
  "begin"
  "end"
  "finalization"
  "implementation"
  "inherited"
  "initialization"
  "interface"
  "read"
  "with"
  "write"
] @keyword

[
  "constructor"
  "destructor"
  "function"
  "operator"
  "procedure"
  "reference to"
] @keyword.function

[
  "array"
  "class"
  "const"
  "cppclass"
  "dispinterface"
  "file"
  "helper"
  "label"
  "library"
  "objccategory"
  "objcclass"
  "objcprotocol"
  "object"
  "of"
  "package"
  "program"
  "property"
  "record"
  "resourcestring"
  "set"
  "threadvar"
  "type"
  "unit"
  "var"
] @keyword.storage.type

(interface_type
  "interface" @keyword.storage.type)

(helper_type
  "interface" @keyword.storage.type)

[
  "abstract"
  "add"
  "align"
  "bitpacked"
  "constref"
  "default"
  "delayed"
  "dependency"
  "dispid"
  "generic"
  "implements"
  "index"
  "name"
  "nested"
  "nodefault"
  "out"
  "packed"
  "private"
  "protected"
  "public"
  "published"
  "readonly"
  "remove"
  "resident"
  "sealed"
  "specialize"
  "stored"
  "strict"
  "writeonly"
  (modifier_name)
] @keyword.storage.modifier

(parameter
  [
    "const"
    "var"
  ] @keyword.storage.modifier)

[
  "and"
  "as"
  "div"
  "in"
  "is"
  "mod"
  "not"
  "or"
  "shl"
  "shr"
  "xor"
] @keyword.operator

(procedure_type
  "is" @keyword.storage.modifier)

[
  "case"
  "else"
  "if"
  "otherwise"
  "then"
] @keyword.control.conditional

(case_statement
  [
    "end"
    "of"
  ] @keyword.control.conditional)

[
  "do"
  "downto"
  "for"
  "repeat"
  "to"
  "until"
  "while"
] @keyword.control.repeat

(for_statement
  [
    "in"
    "var"
  ] @keyword.control.repeat)

(helper_type
  "for" @keyword.storage.type)

(with_statement
  "do" @keyword)

[
  "at"
  "except"
  "finally"
  "on"
  "raise"
  "try"
] @keyword.control.exception

(try_statement
  "end" @keyword.control.exception)

(exception_handler
  "do" @keyword.control.exception)

(except_else
  "else" @keyword.control.exception)

"goto" @keyword.control

[
  "contains"
  "exports"
  "requires"
  "uses"
] @keyword.control.import

(used_unit
  "in" @keyword.control.import)

(class_type
  "end" @keyword.storage.type)

(helper_type
  "end" @keyword.storage.type)

(interface_type
  "end" @keyword.storage.type)

(record_type
  "end" @keyword.storage.type)

; Signs
[
  "*"
  "**"
  "*="
  "+"
  "+="
  "-"
  "-="
  ".."
  "/"
  "/="
  ":="
  "<"
  "<="
  "<>"
  "="
  ">"
  "><"
  ">="
  "@"
  "^"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(attribute_list
  [
    "["
    "]"
  ] @attribute)

; What an `asm` has, as gas and nasm say it
(asm_instruction
  (identifier) @variable)

((asm_instruction
  (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]*_[A-Z0-9_]+$"))

((asm_instruction
  (identifier) @variable.builtin)
  (#match? @variable.builtin
    "(?i)^([er]?([abcd]x|[sd]i|[sb]p|ip)|[abcd][hl]|(si|di|sp|bp)l|r[0-9]+[bdlw]?|[xyz]?mm[0-9]+|st|[cdefgs]s|[cd]r[0-9]+|[dqsvwx][0-9]+|lr|pc|[wx]zr|ctr)$"))

((asm_instruction
  (identifier) @type.builtin)
  (#match? @type.builtin "(?i)^([bdoqtxyz]?word|dqword|byte|[xyz]mmword|single|double|extended)$"))

((asm_instruction
  (identifier) @keyword.operator)
  (#match? @keyword.operator "(?i)^(ptr|offset|type|size|vmtoffset|dmtindex|near|short|far)$"))

(asm_instruction
  name: (identifier) @keyword.operator)

((asm_instruction
  name: (identifier) @keyword.storage.type)
  (#match? @keyword.storage.type "(?i)^d[bdqtw]$"))

(asm_prefix) @keyword.storage.modifier

; Labels, and what jumps to them
[
  (asm_label
    name: (_) @label)
  (asm_instruction
    (asm_name) @label)
]

(asm_instruction
  name: (asm_name) @keyword.directive)

((asm_instruction
  name: (identifier) @_jump
  .
  (identifier) @label)
  (#match? @_jump "(?i)^(j[a-z]+|loop[a-z]*)$"))

((asm_instruction
  name: (identifier) @_jump
  .
  (identifier) @function .)
  (#match? @_jump "(?i)^call$"))
