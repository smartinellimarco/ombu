; inherits: _basic

; Directives
[
  "#assert"
  "#cmdline"
  "#define"
  "#dynamic"
  "#else"
  "#elseif"
  "#elseifdef"
  "#elseifndef"
  "#endif"
  "#endmacro"
  "#error"
  "#if"
  "#ifdef"
  "#ifndef"
  "#inclib"
  "#lang"
  "#libpath"
  "#macro"
  "#pragma"
  "#print"
  "#static"
  "#undef"
] @keyword.directive

[
  "#include"
  "once"
] @keyword.control.import

(preproc_include
  (string) @string.special.path)

(preproc_define
  name: (identifier) @constant)

(preproc_define
  name: (identifier) @function.macro
  parameters: (_))

(preproc_macro
  name: (identifier) @function.macro)

(macro_parameters
  (identifier) @variable.parameter)

(preproc_condition
  (identifier) @constant)

(preproc_call
  (preproc_text) @string)

; Names
(namespace
  name: (identifier) @namespace)

(using_statement
  (identifier) @namespace)

(qualified_name
  (identifier) @namespace)

(qualified_name
  name: (identifier) @type)

(namespace
  name: (qualified_name
    name: (identifier) @namespace))

(using_statement
  (qualified_name
    name: (identifier) @namespace))

(procedure
  name: (qualified_name
    (identifier) @type))

(procedure
  name: (qualified_name
    name: (identifier) @function.method))

(procedure
  [
    "constructor"
    "destructor"
  ]
  name: (identifier) @type)

(type_alias
  name: (identifier) @type)

(enum_definition
  name: (identifier) @type.enum)

(enum_entry
  name: (identifier) @type.enum.variant)

(operator_name
  (identifier) @type)

(operator_name
  (identifier) @function.method .)

(operator_name
  [
    "&"
    "&="
    "*"
    "*="
    "+"
    "+="
    "-"
    "-="
    "->"
    "/"
    "/="
    "<"
    "<="
    "<>"
    "="
    ">"
    ">="
    "@"
    "\\"
    "\\="
    "^"
    "^="
  ] @operator)

((identifier) @variable.builtin
  (#match? @variable.builtin "(?i)^(base|this|__\\w+__)$"))

((identifier) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "(?i)^(true|false)$"))

((identifier) @constant.builtin
  (#match? @constant.builtin "(?i)^null$"))

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(acos|allocate|asin|bin|bit|bitreset|bitset|callocate|cast|cbool|cbyte|clngint|condcreate|cptr|cshort|csign|cubyte|cuint|culng|culngint|cunsg|curdir|cushort|cva_arg|dateadd|datepart|dateserial|datevalue|day|deallocate|defined|dir|dylibload|dylibsymbol|environ|exepath|format|frac|getkey|getmouse|hibyte|hiword|hour|iif|imagecreate|instrrev|isdate|lobyte|loword|minute|month|multikey|mutexcreate|now|offsetof|procptr|reallocate|rgb|rgba|second|setdate|sizeof|strptr|threadcreate|timeserial|timevalue|typeof|ucase|valint|vallng|valuint|valulng|varptr|wbin|wchr|weekday|whex|woct|wspace|wstr|wstring|year)[$]?$"))

((call_statement
  function: (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(assert|assertwarn|bload|bsave|chain|condbroadcast|conddestroy|condsignal|condwait|deallocate|dylibfree|exec|flip|getjoystick|getmouse|imagedestroy|imageinfo|mutexdestroy|mutexlock|mutexunlock|screeninfo|screenlock|screenres|screenset|screensync|screenunlock|setenviron|setmouse|setdate|settime|threaddetach|threadwait|windowtitle|winput)$"))

(call_statement
  (call_expression
    function: (identifier) @function.builtin
    (#match? @function.builtin "(?i)^(assert|assertwarn|deallocate|imagedestroy|mutexdestroy|mutexlock|mutexunlock|screenlock|screenres|screenunlock|threaddetach|threadwait|windowtitle)$")))

; Keywords
[
  "enum"
  "union"
  "var"
] @keyword.storage.type

[
  "alias"
  "explicit"
  "extends"
  "field"
  "lib"
] @keyword.storage.modifier

[
  "constructor"
  "destructor"
  "operator"
  "property"
] @keyword.function

[
  "asm"
  "extern"
  "namespace"
  "scope"
  "with"
] @keyword

(using_statement
  "using" @keyword.control.import)

[
  "delete"
  "new"
  "threadcall"
  "typeof"
] @keyword.operator

(type_argument
  "any" @type.builtin)

((identifier) @type.builtin
  (#match? @type.builtin "(?i)^any$"))

(type_argument
  (identifier) @type)

((type_argument
  (identifier) @type.builtin)
  (#match? @type.builtin "(?i)^(boolean|byte|double|integer|long|longint|short|single|string|ubyte|uinteger|ulong|ulongint|ushort|wstring|zstring)$"))

(open_expression
  [
    "access"
    "append"
    "as"
    "binary"
    "com"
    "encoding"
    "for"
    "input"
    "len"
    "lock"
    "lpt"
    "open"
    "output"
    "pipe"
    "random"
    "read"
    "shared"
    "write"
  ] @keyword)

(type_expression
  "type" @keyword.operator)

(access_label
  ":" @punctuation.delimiter)

; Literals
(escape_sequence) @constant.character.escape


; Signs
[
  "->"
  ".."
  "..."
] @operator

(preproc_macro
  "?" @operator)


(sized_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_expression
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  "{"
  "}"
] @punctuation.bracket

((comment) @comment.block
  (#match? @comment.block "^/"))
