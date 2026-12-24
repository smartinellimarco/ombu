; From Helix (MPL-2.0).

(identifier) @variable

; Types
[
  (enum_type_def_decl
    name: (identifier) @type)
  (named_type
    name: (identifier) @type)
  (type_def_decl
    name: (identifier) @type)
]

[
  (impl_machine_decl
    name: (identifier) @type)
  (spec_machine_decl
    name: (identifier) @type)
  (interface_decl
    name: (identifier) @type)
]

[
  (ctor_expr
    interface_name: (identifier) @type)
  (bind_expr
    (identifier) @type)
]

[
  (enum_elem
    name: (identifier) @type.enum.variant)
  (numbered_enum_elem
    name: (identifier) @type.enum.variant)
]

(primitive_type) @type.builtin

[
  "data"
  "eventset"
  "map"
  "seq"
  "set"
] @type.builtin

; Events and states
[
  (event_decl
    name: (identifier) @constant)
  (event_id
    (identifier) @constant)
  (non_default_event
    (identifier) @constant)
]

(send_stmt
  event: (expr
    (primitive_expr
      (identifier) @constant)))

[
  (state_decl
    name: (identifier) @label)
  (state_name
    state: (identifier) @label)
]

[
  (temperature_cold)
  (temperature_hot)
] @keyword.storage.modifier

; Modules and tests
[
  (implementation_decl
    impl_name: (identifier) @namespace)
  (named_module
    (identifier) @namespace)
  (named_module_decl
    name: (identifier) @namespace)
]

[
  (refinement_test_decl
    test_name: (identifier) @function)
  (safety_test_decl
    test_name: (identifier) @function)
]

[
  (refinement_test_decl
    main_machine: (identifier) @type)
  (safety_test_decl
    main_machine: (identifier) @type)
  (implementation_decl
    main_machine: (identifier) @type)
]

; Functions
[
  (foreign_fun_decl
    name: (identifier) @function)
  (p_fun_decl
    name: (identifier) @function)
  (pure_decl
    name: (identifier) @function)
]

[
  (fun_call_expr
    .
    (identifier) @function)
  (fun_call_stmt
    .
    (identifier) @function)
]

[
  (on_event_do_action
    fun_name: (identifier) @function)
  (on_event_goto_state
    fun_name: (identifier) @function)
  (state_entry
    fun_name: (identifier) @function)
  (state_exit
    fun_name: (identifier) @function)
]

(fun_param
  name: (identifier) @variable.parameter)

[
  "choose"
  "format"
  "keys"
  "print"
  "sizeof"
  "values"
] @function.builtin

; Fields
[
  (iden_type
    name: (identifier) @variable.other.member)
  (named_tuple_access_expr
    field: (identifier) @variable.other.member)
  (named_tuple_body
    (identifier) @variable.other.member)
]

; Keywords
[
  "enum"
  "event"
  "interface"
  "machine"
  "module"
  "scenario"
  "spec"
  "state"
  "test"
  "type"
  "var"
] @keyword.storage.type

[
  "Lemma"
  "Proof"
  "Theorem"
  "axiom"
  "implementation"
  "init-condition"
  "invariant"
  "param"
] @keyword.storage.type

[
  "fun"
  "pure"
] @keyword.function

"start" @keyword.storage.modifier

[
  "announce"
  "assert"
  "assume"
  "compose"
  "creates"
  "defer"
  "do"
  "ensures"
  "entry"
  "except"
  "exit"
  "goto"
  "hidee"
  "hidei"
  "ignore"
  "main"
  "observes"
  "on"
  "pairwise"
  "prove"
  "raise"
  "receive"
  "receives"
  "refines"
  "rename"
  "requires"
  "send"
  "sends"
  "union"
  "using"
  "wise"
  "with"
] @keyword

[
  "as"
  "exists"
  "forall"
  "in"
  "inflight"
  "is"
  "new"
  "sent"
  "targets"
  "to"
] @keyword.operator

[
  "case"
  "else"
  "if"
] @keyword.control.conditional

(foreach_stmt
  "in" @keyword.control.repeat)

[
  "foreach"
  "while"
  (break_stmt)
  (continue_stmt)
] @keyword.control.repeat

"return" @keyword.control.return

[
  "halt"
  (null_literal)
] @constant.builtin

"default" @function.builtin

"this" @variable.builtin

(primitive_type
  _ @type.builtin)

; Literals
(bool_literal) @constant.builtin.boolean

(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(string_literal) @string

; Signs
[
  "!"
  "!="
  "$"
  "$$"
  "%"
  "&&"
  "*"
  "+"
  "+="
  "-"
  "-="
  "->"
  "/"
  "<"
  "<="
  "<==>"
  "="
  "=="
  "==>"
  ">"
  ">="
  "||"
] @operator

[
  ","
  "."
  ":"
  "::"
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

(line_comment) @comment.line

(block_comment) @comment.block
