; From Helix (MPL-2.0).

[
  (identifier)
  (macro_var)
] @variable

; Types
[
  (constant)
  (generic_instance_type)
  (generic_type)
] @type

(nilable_constant
  "?" @type)

(nilable_type
  "?" @type)

(union_type
  "|" @operator)

(const_assign
  lhs: (constant) @constant)

((constant) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(enum_def
  body: (expressions
    [
      (constant) @type.enum.variant
      (const_assign
        lhs: (constant) @type.enum.variant)
    ]))

(module_def
  name: (constant) @namespace)

(lib_def
  name: (constant) @namespace)

(annotation
  "@[" @attribute
  "]" @attribute)

(annotation
  (constant) @attribute)

(forall
  (constant) @type.parameter)

(generic_type
  params: (param_list
    (constant) @type.parameter))

; Members and parameters
[
  (class_var)
  (instance_var)
] @variable.other.member

(named_expr
  name: (identifier) @variable.parameter)

(named_type
  name: (identifier) @variable.other.member)

(c_struct_fields
  name: (identifier) @variable.other.member)

(union_fields
  name: (identifier) @variable.other.member)

(param
  name: (identifier) @variable.parameter)

(splat_param
  name: (identifier) @variable.parameter)

(double_splat_param
  name: (identifier) @variable.parameter)

(block_param
  name: (identifier) @variable.parameter)

(fun_param
  name: (identifier) @variable.parameter)

; Functions
(method_def
  name: [
    (identifier)
    (operator)
  ] @function)

(abstract_method_def
  name: [
    (identifier)
    (operator)
  ] @function)

(fun_def
  name: (_) @function)

(macro_def
  name: (_) @function.macro)

(call
  method: (identifier) @function.method)

(call
  !receiver
  method: (identifier) @function)

(implicit_object_call
  method: (identifier) @function.method)

(method_proc
  method: (_) @function.method)

(assign_call
  method: (identifier) @variable.other.member)

((call
  !receiver
  method: (identifier) @function.builtin)
  (#any-of? @function.builtin "abort"
    "at_exit" "caller" "exit" "gets" "loop" "p" "p!" "pp" "pp!" "print" "printf" "puts" "rand" "read_line"
    "record" "sleep" "spawn" "sprintf" "system"))

((call
  !receiver
  method: (identifier) @function.builtin)
  (#match? @function.builtin "^(class_)?(getter|property|setter)[?!]?$|^(def_(clone|equals|equals_and_hash|hash)|delegate|forward_missing_to)$"
))

(call
  !receiver
  method: (identifier) @_macro
  arguments: (argument_list
    [
      (type_declaration
        var: (_) @variable.other.member)
      (assign
        lhs: (_) @variable.other.member)
      (identifier) @variable.other.member
    ])
  (#match? @_macro "^(class_)?(getter|property|setter)[?!]?$"))

((call
  !receiver
  method: (identifier) @keyword.control.exception)
  (#eq? @keyword.control.exception "raise"))

((call
  method: (identifier) @keyword.operator)
  (#any-of? @keyword.operator "as" "as?" "is_a?" "nil?" "responds_to?"))

; Literals
(char
  [
    "'"
    (literal_content)
  ] @string)

(string
  [
    "\""
    (literal_content)
  ] @string)

(heredoc_body
  (literal_content) @string)

[
  (heredoc_end)
  (heredoc_start)
] @label

(command
  [
    "`"
    (literal_content)
  ] @string)

(symbol
  [
    ":"
    ":\""
    "\""
    (literal_content)
  ] @string.special.symbol)

(regex
  [
    "/"
    (literal_content)
  ] @string.regexp)

(regex_modifier) @string.special

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(nil) @constant.builtin

(pseudo_constant) @constant.builtin

[
  (self)
  (special_variable)
  (underscore)
] @variable.builtin

((identifier) @variable.builtin
  (#any-of? @variable.builtin "previous_def" "super"))

(comment) @comment.line

((comment)+ @comment.line.documentation
  .
  [
    (abstract_method_def)
    (alias)
    (annotation_def)
    (c_struct_def)
    (class_def)
    (const_assign)
    (enum_def)
    (lib_def)
    (macro_def)
    (method_def)
    (module_def)
    (struct_def)
    (type_def)
    (union_def)
  ])

[
  (loc_pragma_location)
  (loc_pragma_pop)
  (loc_pragma_push)
] @comment.line

; Keywords
[
  "asm"
  "begin"
  "do"
  "end"
  "of"
  "out"
  "select"
  "uninitialized"
  "verbatim"
  "with"
] @keyword

[
  "def"
  "fun"
  "macro"
] @keyword.function

(method_def
  "end" @keyword.function)

(macro_def
  "end" @keyword.function)

(fun_def
  "end" @keyword.function)

(class_def
  "end" @keyword.storage.type)

(struct_def
  "end" @keyword.storage.type)

(c_struct_def
  "end" @keyword.storage.type)

(union_def
  "end" @keyword.storage.type)

(module_def
  "end" @keyword.storage.type)

(lib_def
  "end" @keyword.storage.type)

(enum_def
  "end" @keyword.storage.type)

(if
  "end" @keyword.control.conditional)

(unless
  "end" @keyword.control.conditional)

(case
  "end" @keyword.control.conditional)

(while
  "end" @keyword.control.repeat)

(until
  "end" @keyword.control.repeat)

[
  "alias"
  "annotation"
  "class"
  "enum"
  "lib"
  "module"
  "struct"
  "type"
  "union"
] @keyword.storage.type

[
  "abstract"
  "forall"
  (private)
  (protected)
] @keyword.storage.modifier

[
  "alignof"
  "instance_alignof"
  "instance_sizeof"
  "offsetof"
  "pointerof"
  "sizeof"
  "typeof"
] @keyword.operator

[
  "case"
  "else"
  "elsif"
  "if"
  "then"
  "unless"
  "when"
] @keyword.control.conditional

(in
  "in" @keyword.control.conditional)

(conditional
  [
    "?"
    ":"
  ] @keyword.control.conditional)

[
  "break"
  "for"
  "next"
  "until"
  "while"
  (break)
  (next)
] @keyword.control.repeat

(macro_for
  "in" @keyword.control.repeat)

[
  "return"
  "yield"
  (return)
] @keyword.control.return

[
  "ensure"
  "rescue"
] @keyword.control.exception

[
  "extend"
  "include"
  "require"
] @keyword.control.import

; Signs
[
  "&"
  "**"
  "->"
  "="
  "=>"
  (operator)
] @operator

(splat_param
  "*" @operator)

(splat
  "*" @operator)

(class_def
  "<" @operator)

(struct_def
  "<" @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

":" @punctuation.delimiter

[
  "("
  ")"
  "["
  "[]"
  "]"
  "]?"
  "{"
  "}"
] @punctuation.bracket

(index_call
  method: (operator) @punctuation.bracket)

(block
  "|" @punctuation.bracket)

(interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

[
  "{%"
  "%}"
  "{{"
  "}}"
] @keyword.directive

; What was said before of the colons
(symbol
  ":" @string.special.symbol)

(conditional
  ":" @keyword.control.conditional)
