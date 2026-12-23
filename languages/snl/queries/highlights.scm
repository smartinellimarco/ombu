; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z\\d_]+$"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin
    "ASYNC" "DEFAULT" "NOEVFLAG" "SYNC" "pvSevrERROR" "pvSevrINVALID" "pvSevrMAJOR" "pvSevrMINOR"
    "pvSevrNONE" "pvSevrOK" "pvStatBAD_SUB" "pvStatCALC" "pvStatCOMM" "pvStatCOS" "pvStatDISABLE"
    "pvStatDISCONN" "pvStatERROR" "pvStatHIGH" "pvStatHIHI" "pvStatHW_LIMIT" "pvStatLINK" "pvStatLOLO"
    "pvStatLOW" "pvStatOK" "pvStatREAD" "pvStatREAD_ACCESS" "pvStatSCAN" "pvStatSIMM" "pvStatSOFT"
    "pvStatSTATE" "pvStatTIMEOUT" "pvStatUDF" "pvStatWRITE" "pvStatWRITE_ACCESS"))

; Types
(basetype
  [
    "evflag"
    "void"
    (prim_type)
  ] @type.builtin)

(basetype
  (identifier) @type)

(structdef
  name: (identifier) @type)

; Members
(member_decl
  (declarator
    (identifier) @variable.other.member))

(member_decl
  (declarator
    (_
      (identifier) @variable.other.member)))

(field_expression
  field: (identifier) @variable.other.member)

; Parameters
(param_decl
  (declarator
    (identifier) @variable.parameter))

(param_decl
  (declarator
    (_
      (identifier) @variable.parameter)))

(param_decl
  (declarator
    (_
      (_
        (identifier) @variable.parameter))))

(preproc_params
  (identifier) @variable.parameter)

(preproc_params
  "..." @variable.parameter)

; Functions
(function_declarator
  declarator: (identifier) @function)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_expression
    field: (identifier) @function.method))

(call_expression
  function: (identifier) @function.builtin
  (#any-of? @function.builtin
    "delay" "efClear" "efSet" "efTest" "efTestAndClear" "macValueGet" "optGet" "pvArrayAssigned"
    "pvArrayConnected" "pvArrayFlushQ" "pvArrayGetCancel" "pvArrayGetComplete" "pvArrayMonitor" "pvArrayPut"
    "pvArrayPutCancel" "pvArrayPutComplete" "pvArrayStopMonitor" "pvArraySync" "pvAssign" "pvAssignCount"
    "pvAssignSubst" "pvAssigned" "pvChannelCount" "pvConnectCount" "pvConnected" "pvCount" "pvFlush"
    "pvFlushQ" "pvFreeQ" "pvGet" "pvGetCancel" "pvGetComplete" "pvGetQ" "pvIndex" "pvMessage" "pvMonitor"
    "pvPut" "pvPutCancel" "pvPutComplete" "pvSeverity" "pvStatus" "pvStopMonitor" "pvSync" "pvTimeStamp"
    "seqMacGet"))

(macro_call
  function: (identifier) @function.macro)

(preproc_function_def
  name: (identifier) @function.macro)

; The states
(program
  name: (identifier) @namespace)

(state_set
  name: (identifier) @type)

(state
  name: (identifier) @label)

(state_statement
  name: (identifier) @label)

(transition
  name: (identifier) @label)

(option
  [
    (option_value)
    name: (identifier)
  ] @constant)

[
  "assign"
  "monitor"
  "option"
  "sync"
  "syncq"
  "to"
] @keyword

[
  "entry"
  "exit"
  "program"
  "ss"
  "state"
] @keyword.storage.type

; Words
[
  "enum"
  "struct"
  "typename"
  "union"
] @keyword.storage.type

[
  "foreign"
  (type_qualifier)
] @keyword.storage.modifier

"sizeof" @keyword.operator

"return" @keyword.control.return

[
  "break"
  "continue"
  "for"
  "while"
] @keyword.control.repeat

[
  "else"
  "if"
  "when"
] @keyword.control.conditional

(transition
  [
    "exit"
    "state"
  ] @keyword.control)

(exit_expression
  "exit" @function.builtin)

(state_statement
  "state" @keyword.control)

; The preprocessor
[
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "defined"
  (preproc_directive)
] @keyword.directive

(line_marker
  "#" @keyword.directive)

"#include" @keyword.control.import

(preproc_def
  name: (identifier) @constant)

(preproc_ifdef
  name: (identifier) @constant)

(preproc_defined
  (identifier) @constant)

((preproc_call
  directive: (preproc_directive) @_directive
  argument: (preproc_arg) @constant)
  (#match? @_directive "undef$"))

; C as it is
[
  "%%"
  "%{"
  "}%"
] @punctuation.special

; Values
[
  (number_literal)
  (line_number)
] @constant.numeric.integer

((number_literal) @constant.numeric.float
  (#match? @constant.numeric.float "^(0[xX].*[.pP]|[^xX]*[.eE])"))

(char_literal) @constant.character

(string_literal) @string

(escape_sequence) @constant.character.escape

; {P}, a macro of the program
(parameter_expansion
  (identifier) @variable.parameter)

[
  (file_name)
  (system_lib_string)
] @string.special.path

(preproc_include
  path: (string_literal) @string.special.path)

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

(conditional_expression
  ":" @operator)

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
  "{"
  "}"
] @punctuation.bracket

(parameter_expansion
  [
    "{"
    "}"
  ] @punctuation.special)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))
