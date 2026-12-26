(identifier) @variable

(member_identifier) @variable.other.member

(suffix) @type.builtin

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#match? @type.builtin "(?i)^(any|boolean|byte|double|integer|long|longint|short|single|string|ubyte|uinteger|ulong|ulongint|ushort|wstring|zstring|_bit|_byte|_float|_integer64|_offset|_unsigned)$"))

[
  "const"
  "pointer"
  "ptr"
  "signed"
  "unsigned"
] @keyword.storage.modifier

(type
  "*" @operator)

(type_clause
  name: (identifier) @type)

(type_definition
  name: (identifier) @type)

(field_declaration
  name: (identifier) @variable.other.member)

; Functions
(procedure
  name: (identifier) @function)

(procedure_clause
  name: (identifier) @function)

(procedure_declaration
  name: (identifier) @function)

(qualified_name
  (identifier) @type)

(qualified_name
  name: (identifier) @function.method)

(define_function
  (identifier) @function)

(define_function
  (call_expression
    function: (identifier) @function))

(call_expression
  function: (identifier) @function)

(call_expression
  function: (member_expression
    member: (member_identifier) @function.method))

(index_expression
  object: (identifier) @variable)

(call_statement
  function: (identifier) @function)

(call_statement
  function: (member_expression
    member: (member_identifier) @function.method))

(call_statement
  .
  (identifier) @function .)

(call_statement
  .
  (member_expression
    member: (member_identifier) @function.method) .)

(call_statement
  "call"
  .
  (identifier) @function)

; The ones that the language brings
((call_statement
  .
  (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(beep|bload|bsave|chain|chdir|circle|clear|close|cls|color|com|cont|copy|defdbl|defint|deflng|defsng|defstr|delete|draw|edit|environ|erase|error|field|files|get|key|kill|line|list|llist|load|locate|lock|merge|mkdir|motor|name|new|out|paint|palette|pcopy|pen|play|poke|preset|pset|put|randomize|read|renum|reset|restore|rmdir|run|save|screen|seek|shell|sleep|sound|stop|strig|swap|system|timer|troff|tron|unlock|view|wait|width|window)$"))

((event_statement
  .
  [
    (identifier) @function.builtin
    (call_expression
      function: (identifier) @function.builtin)
  ])
  (#match? @function.builtin "(?i)^(com|key|pen|play|strig|timer|uevent)$"))

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin "(?i)^(abs|asc|atn|cdbl|chr|cint|clng|cos|csng|cvd|cvi|cvl|cvs|date|environ|eof|erdev|exp|exterr|fileattr|fix|fre|freefile|hex|inkey|inp|input|instr|int|ioctl|lbound|lcase|left|len|loc|lof|log|lpos|ltrim|mid|mkd|mki|mkl|mks|oct|peek|pen|play|pmap|point|pos|right|rnd|rtrim|sadd|screen|seek|sgn|sin|space|spc|sqr|stick|str|strig|string|tab|tan|time|timer|ubound|ucase|usr|val|varptr|varseg)[$]?$"))

((identifier) @variable.builtin
  (#match? @variable.builtin "(?i)^(csrlin|date[$]|erdev[$]?|erl|err|inkey[$]|time[$]|timer)$"))

[
  "?"
  "input"
  "line input"
  "lprint"
  "print"
  "using"
  "write"
] @function.builtin

; Parameters and variables
(parameter
  name: (identifier) @variable.parameter)

(declarator
  name: (call_expression
    function: (identifier) @variable))

(declarator
  name: (call_expression
    function: (member_expression
      member: (member_identifier) @variable.other.member)))

((declaration
  "const"
  (declarator
    name: (identifier) @constant)))

; Keywords
[
  "as"
  "common"
  "const"
  "data"
  "dim"
  "import"
  "let"
  "lset"
  "option"
  "redim"
  "rset"
  "shared"
  "static"
  "type"
] @keyword.storage.type

[
  "byref"
  "byval"
  "import"
  "preserve"
  "seg"
  "shared"
  (attribute)
  (modifier)
] @keyword.storage.modifier

[
  "declare"
  "def"
  "function"
  "sub"
] @keyword.function

[
  "case"
  "else"
  "elseif"
  "if"
  "select"
  "then"
] @keyword.control.conditional

[
  "do"
  "for"
  "loop"
  "next"
  "step"
  "to"
  "until"
  "wend"
  "while"
] @keyword.control.repeat

[
  "call"
  "end"
  "gosub"
  "goto"
  "local"
] @keyword.control

(exit_statement) @keyword.control

[
  "on"
  "resume"
] @keyword.control.exception

(event_statement
  [
    "off"
    "on"
    "stop"
  ] @keyword)

(return_statement
  "return" @keyword.control.return)

(open_statement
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

(option_statement
  (identifier) @keyword)

(relative
  "step" @keyword)

(range
  "to" @keyword.operator)

(binding
  "as" @keyword.operator)

[
  "and"
  "andalso"
  "eqv"
  "imp"
  "is"
  "mod"
  "not"
  "or"
  "orelse"
  "shl"
  "shr"
  "xor"
] @keyword.operator

; What closes a block is as what opens it
((end_clause) @keyword
  (#not-match? @keyword "(?i)(if|select|sub|function|def)$"))

((end_clause) @keyword.control.conditional
  (#match? @keyword.control.conditional "(?i)(if|select)$"))

((end_clause) @keyword.function
  (#match? @keyword.function "(?i)(sub|function|constructor|destructor|operator|property|def)$"))

((end_clause) @keyword.storage.type
  (#match? @keyword.storage.type "(?i)(type|union|enum)$"))

(metacommand) @keyword.directive

; Labels
(line_number) @label

(label
  name: (identifier) @label)

(goto_statement
  label: (identifier) @label)

(on_statement
  label: (identifier) @label)

(resume_statement
  label: (identifier) @label)

; Literals
(string) @string

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9]*([.]|[0-9][eEdD!#fF])"))

; Signs
[
  "="
  "=>"
] @operator

(assignment
  operator: _ @operator)

(binary_expression
  operator: _ @operator)

(binary_expression
  operator: [
    "and"
    "andalso"
    "eqv"
    "imp"
    "is"
    "mod"
    "or"
    "orelse"
    "shl"
    "shr"
    "xor"
  ] @keyword.operator)

(comparison
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

(unary_expression
  operator: "not" @keyword.operator)

(file_number
  "#" @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line

(line_continuation) @punctuation.special
