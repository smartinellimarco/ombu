(comment) @comment.line

; Names

(identifier) @variable

((identifier) @variable.builtin
  (#match? @variable.builtin "^(?i:m|super)$"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(parameter
  name: (identifier) @variable.parameter)

(member_expression
  member: (identifier) @variable.other.member)

(attribute_expression
  "@" @operator
  attribute: (identifier) @attribute)

(attribute_expression
  "?@" @operator
  attribute: (identifier) @attribute)

(field
  name: (identifier) @variable.other.member)

(const_declaration
  name: (identifier) @constant)

(compile_constant
  name: (identifier) @constant)

(compile_if
  condition: (identifier) @constant)

(compile_else_if
  condition: (identifier) @constant)

[
  (label
    name: (identifier) @label)
  (goto_statement
    label: (identifier) @label)
]

; Types

(path
  (identifier) @namespace)

(type
  (path
    (identifier) @type
    .))

((type
  (path
    .
    (identifier) @type.builtin
    .))
  (#match? @type.builtin "^(?i:boolean|double|dynamic|float|integer|interface|longinteger|object|string|void)$"))

[
  (class_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (enum_declaration
    name: (identifier) @type)
  (type_declaration
    name: (identifier) @type)
]

(enum_member
  name: (identifier) @type.enum.variant)

(new_expression
  class: (path
    (identifier) @constructor
    .))

(annotation
  "@" @attribute
  name: (path
    (identifier) @attribute))

; Functions

(function_declaration
  name: (identifier) @function)

(class_body
  (function_declaration
    name: (identifier) @function.method))

(method_signature
  name: (identifier) @function.method)

((function_declaration
  name: (identifier) @constructor)
  (#match? @constructor "^(?i:new)$"))

(call
  function: (identifier) @function)

((call
  function: (identifier) @function.builtin)
  (#match? @function.builtin
    "^(?i:abs|asc|atn|box|cdbl|chr|cint|copyfile|cos|createdirectory|createobject|csng|deletedirectory|deletefile|eval|exp|findmemberfunction|fix|formatdrive|formatjson|getglobalaa|getinterface|getlastruncompileerror|getlastrunruntimeerror|instr|int|invalid|lcase|left|len|listdir|log|matchfiles|mid|movefile|objfun|parsejson|pos|readasciifile|rebootsystem|right|rnd|roku_ads|run|rungarbagecollector|sgn|sin|sleep|sqr|str|stri|string|stringi|strtoi|substitute|tab|tan|tr|type|ucase|uptime|val|wait|writeasciifile)$")
  (#is-not? local))

((call
  function: (identifier) @variable.builtin)
  (#match? @variable.builtin "^(?i:super)$"))

(call
  function: (member_expression
    member: (identifier) @function.method))

(callfunc_expression
  function: (identifier) @function.method)

(template_string
  tag: (identifier) @function.macro)

; Literals

[
  (string)
  (template_string)
] @string

(escape_sequence) @constant.character.escape

(interpolation) @none

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

(regex) @string.regexp

(library_statement
  path: (string) @string.special.path)

(import_statement
  path: (string) @string.special.path)

(pair
  key: (_) @variable.other.member)

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(invalid) @constant.builtin

((identifier) @constant.builtin
  (#match? @constant.builtin "^(FUNCTION_NAME|LINE_NUM|PKG_LOCATION|PKG_PATH|SOURCE_FILE_PATH|SOURCE_FUNCTION_NAME|SOURCE_LINE_NUM|SOURCE_LOCATION|SOURCE_NAMESPACE_NAME|SOURCE_NAMESPACE_ROOT_NAME)$"))

(message) @string

; Keywords

[
  "dim"
  "end"
  "goto"
  "print"
  "stop"
  "typecast"
] @keyword

(print_statement
  "?" @keyword)

[
  "end function"
  "end sub"
  "function"
  "sub"
] @keyword.function

(type
  "function" @type.builtin)

[
  "alias"
  "class"
  "const"
  "end class"
  "end enum"
  "end interface"
  "end namespace"
  "enum"
  "interface"
  "namespace"
  "type"
] @keyword.storage.type

[
  "extends"
  "optional"
  "override"
  "private"
  "protected"
  "public"
] @keyword.storage.modifier

[
  "and"
  "as"
  "mod"
  "new"
  "not"
  "or"
] @keyword.operator

[
  "import"
  "library"
] @keyword.control.import

[
  "else"
  "else if"
  "end if"
  "if"
  "then"
] @keyword.control.conditional

[
  "continue"
  "end for"
  "end while"
  "exit for"
  "exit while"
  "for"
  "for each"
  "in"
  "next"
  "step"
  "to"
  "while"
] @keyword.control.repeat

[
  "catch"
  "end try"
  "throw"
  "try"
] @keyword.control.exception

"return" @keyword.control.return

[
  "#const"
  "#else"
  "#else if"
  "#end if"
  "#error"
  "#if"
] @keyword.directive

; Signs

[
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "<>"
  "="
  ">"
  ">="
  ">>"
  ">>="
  "??"
  "\\"
  "\\="
  "^"
] @operator

[
  ","
  "."
  ":"
  ";"
  "?."
  "@."
] @punctuation.delimiter

(ternary_expression
  [
    ":"
    "?"
  ] @operator)

[
  "("
  ")"
  "?("
  "?["
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
