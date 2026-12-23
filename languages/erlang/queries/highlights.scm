(var) @variable

(atom) @string.special.symbol

((atom) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

; Literals
(string) @string

(char) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (shebang)
  (comment)
] @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^%+ @"))

(shebang) @keyword.directive

; Parameters
(function_clause
  args: (expr_args
    (var) @variable.parameter))

(fun_clause
  args: (expr_args
    (var) @variable.parameter))

(macro_lhs
  args: (var_args
    (var) @variable.parameter))

(type_name
  args: (var_args
    (var) @type.parameter))

((var) @variable.builtin
  (#eq? @variable.builtin "_"))

; Functions
(function_clause
  name: (atom) @function)

(call
  expr: (atom) @function)

(call
  expr: (var) @function)

(fa
  fun: (atom) @function)

[
  (internal_fun
    fun: (atom) @function)
  (external_fun
    fun: (atom) @function)
]

(spec
  fun: (atom) @function)

(callback
  fun: (atom) @function)

((call
  expr: (atom) @keyword.control.exception)
  (#any-of? @keyword.control.exception "error" "exit" "throw"))

; Modules
(module
  name: (atom) @namespace)

(remote_module
  module: (atom) @namespace)

(module_attribute
  name: (atom) @namespace)

(behaviour_attribute
  name: (atom) @namespace)

(import_attribute
  module: (atom) @namespace)

; Types and records
(type_name
  name: (atom) @type)

((call
  expr: (atom) @type)
  (#has-ancestor? @type "type_sig" "type_alias" "opaque" "nominal" "field_type"))

(export_type_attribute
  (fa
    fun: (atom) @type))

(record_decl
  name: (atom) @type)

(record_name
  "#" @type
  name: (atom) @type)

(record_field
  name: (atom) @variable.other.member)

(record_field_name
  name: (atom) @variable.other.member)

(map_field
  key: (atom) @variable.other.member)

(bit_type_list
  (atom) @type.builtin)

(bit_type_unit
  "unit" @type.builtin)

(try_class
  class: (atom) @type)

; Macros
(macro_lhs
  name: (_) @constant)

(macro_lhs
  name: (_) @function.macro
  args: (_))

(macro_call_expr
  "?" @constant
  name: (_) @constant)

(macro_call_expr
  "?" @function.macro
  name: (_) @function.macro
  args: (_))

[
  "after"
  "begin"
  "end"
  "of"
  "when"
] @keyword

"fun" @keyword.function

[
  "and"
  "andalso"
  "band"
  "bnot"
  "bor"
  "bsl"
  "bsr"
  "bxor"
  "div"
  "not"
  "or"
  "orelse"
  "rem"
  "xor"
] @keyword.operator

[
  "case"
  "else"
  "if"
  "maybe"
  "receive"
] @keyword.control.conditional

(case_expr
  "of" @keyword.control.conditional)

[
  "catch"
  "try"
] @keyword.control.exception

(try_after
  "after" @keyword.control.exception)

; Signs
[
  "!"
  "&&"
  "*"
  "+"
  "++"
  "-"
  "--"
  "->"
  ".."
  "/"
  "/="
  ":"
  "::"
  ":="
  "<"
  "<-"
  "<:-"
  "<:="
  "<="
  "="
  "=/="
  "=:="
  "=<"
  "=="
  "==>>"
  "=>"
  ">"
  ">="
  "?="
  "|"
  "||"
] @operator

[
  ","
  "."
  ";"
] @punctuation.delimiter

(remote_module
  ":" @punctuation.delimiter)

(module
  ":" @punctuation.delimiter)

[
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(map_expr
  "#" @punctuation.bracket)

(map_expr_update
  "#" @punctuation.bracket)

(map_comprehension
  "#" @punctuation.bracket)

(macro_string
  "?" @constant
  name: (_) @constant)

(dyn_pattern_marker) @operator

(ssr_definition
  "ssr" @keyword)

(ssr_where
  "where" @keyword)

(export_record_attribute
  "-" @keyword.control.import
  "export_record" @keyword.control.import)

(import_record_attribute
  "-" @keyword.control.import
  "import_record" @keyword.control.import)

(deprecated_wildcard) @constant.builtin

; Attributes and directives
(attr_name
  "-" @attribute
  name: (atom) @attribute)

(wild_attribute
  name: (attr_name
    name: (atom) @_name)
  value: [
    (string)
    (list)
    (concatables)
  ] @comment.block.documentation
  (#any-of? @_name "doc" "moduledoc"))

(module_attribute
  "-" @keyword.storage.type
  "module" @keyword.storage.type)

(record_decl
  "-" @keyword.storage.type
  "record" @keyword.storage.type)

(type_alias
  "-" @keyword.storage.type
  "type" @keyword.storage.type)

(opaque
  "-" @keyword.storage.type
  "opaque" @keyword.storage.type)

(nominal
  "-" @keyword.storage.type
  "nominal" @keyword.storage.type)

(spec
  "-" @keyword
  "spec" @keyword)

(callback
  "-" @keyword
  "callback" @keyword)

(behaviour_attribute
  "-" @keyword
  [
    "behavior"
    "behaviour"
  ] @keyword)

(export_attribute
  "-" @keyword.control.import
  "export" @keyword.control.import)

(export_type_attribute
  "-" @keyword.control.import
  "export_type" @keyword.control.import)

(import_attribute
  "-" @keyword.control.import
  "import" @keyword.control.import)

(optional_callbacks_attribute
  "-" @keyword
  "optional_callbacks" @keyword)

(compile_options_attribute
  "-" @keyword.directive
  "compile" @keyword.directive)

(feature_attribute
  "-" @keyword.directive
  "feature" @keyword.directive)

(file_attribute
  "-" @keyword.directive
  "file" @keyword.directive)

(deprecated_attribute
  "-" @keyword
  "deprecated" @keyword)

(pp_define
  "-" @keyword.directive
  "define" @keyword.directive)

(pp_undef
  "-" @keyword.directive
  "undef" @keyword.directive)

(pp_ifdef
  "-" @keyword.directive
  "ifdef" @keyword.directive
  name: (_) @constant)

(pp_ifndef
  "-" @keyword.directive
  "ifndef" @keyword.directive
  name: (_) @constant)

(pp_undef
  name: (_) @constant)

(pp_if
  "-" @keyword.directive
  "if" @keyword.directive)

(pp_elif
  "-" @keyword.directive
  "elif" @keyword.directive)

[
  (pp_else)
  (pp_endif)
] @keyword.directive

(pp_include
  "-" @keyword.control.import
  "include" @keyword.control.import)

(pp_include_lib
  "-" @keyword.control.import
  "include_lib" @keyword.control.import)
