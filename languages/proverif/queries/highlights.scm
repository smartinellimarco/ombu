(identifier) @variable

; Types

(_
  type: (identifier) @type)

(types
  (identifier) @type)

((identifier) @type.builtin
  (#any-of? @type.builtin "bitstring" "bool" "channel" "nat" "time")
  (#has-parent? @type.builtin
    "const_declaration" "free_declaration" "function_declaration" "new_expression" "new_process"
    "typed_name" "types"))

(type_declaration
  name: (identifier) @type)

(table_declaration
  name: (identifier) @type)

(_
  table: (identifier) @type)

; What is declared

(const_declaration
  name: (identifier) @constant)

(free_declaration
  name: (identifier) @constant)

(channel_declaration
  name: (identifier) @constant)

(event_declaration
  name: (identifier) @function)

(function_declaration
  name: (identifier) @function)

(letfun_declaration
  name: (identifier) @function)

(macro_definition
  name: (identifier) @function.macro)

(expand_declaration
  name: (identifier) @function.macro)

(predicate_declaration
  name: (identifier) @function)

(process_declaration
  name: (identifier) @function)

(parameters
  (typed_name
    name: (identifier) @variable.parameter))

(parameters
  (typed_names
    (identifier) @variable.parameter))

(parameters
  (typed_names
    (typed_name
      name: (identifier) @variable.parameter)))

(set_declaration
  name: (identifier) @variable.other.member)

(set_declaration
  value: (identifier) @constant.builtin)

(option
  name: _ @attribute)

(option
  value: (identifier) @constant)

(bindings
  (binding
    .
    (identifier) @variable.other.member
    "="))

; What is called

(application
  name: (identifier) @function)

((application
  name: (identifier) @function.builtin)
  (#any-of? @function.builtin "attacker" "is_nat" "mess" "subterm"))

(application
  name: "not" @function.builtin)

(application_pattern
  name: (identifier) @function)

(call
  name: (identifier) @function)

(event_process
  name: (identifier) @function)

(event_expression
  name: (identifier) @function)

(application
  name: "event"
  arguments: (arguments
    (identifier) @function))

(application
  name: "inj-event"
  arguments: (arguments
    (identifier) @function))

(projection) @function.builtin

(sync_process
  (identifier) @label)

(output_process
  "out" @function.builtin)

[
  "choice"
  "diff"
] @function.builtin

; Literals

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(boolean) @constant.builtin.boolean

(fail) @constant.builtin

(nil) @constant.builtin

(integer) @constant.numeric.integer

(string) @string

(escape_sequence) @constant.character.escape

(comment) @comment.block

(preproc) @keyword.directive

; Signs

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
  "{"
  "}"
] @punctuation.bracket

(binary_expression
  operator: _ @operator)

(addition_pattern
  "+" @operator)

(wildcard
  "*" @operator)

(binding
  "!" @operator)

(replication
  "!" @keyword.control.repeat)

[
  "->"
  "/"
  "<-"
  "<-R"
  "<->"
  "<=>"
  "="
  "@"
  "|"
] @operator

(foreach_process
  "<=" @operator)

(replication
  "<=" @operator)

; Keywords

[
  "channel"
  "clauses"
  "const"
  "def"
  "equation"
  "event"
  "expand"
  "free"
  "fun"
  "implementation"
  "letfun"
  "letproba"
  "param"
  "pred"
  "proba"
  "reduc"
  "table"
  "type"
] @keyword.storage.type

(channel_declaration
  "channel" @keyword.storage.type)

[
  "axiom"
  "elimtrue"
  "equivalence"
  "let"
  "lemma"
  "noninterf"
  "noselect"
  "nounif"
  "process"
  "proof"
  "public_vars"
  "putbegin"
  "query"
  "restriction"
  "secret"
  "select"
  "set"
  "weaksecret"
] @keyword

(not_declaration
  "not" @keyword)

(event_process
  "event" @keyword)

(event_expression
  "event" @keyword)

(application
  name: "event" @keyword)

[
  "among"
  "for"
  "forall"
  "in"
  "inj-event"
  "new"
  "or"
  "otherwise"
  "suchthat"
] @keyword.operator

(input_process
  "in" @function.builtin)

[
  "get"
  "insert"
  "phase"
  "sync"
] @keyword

(yield) @keyword.control.return

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

[
  "do"
  "foreach"
] @keyword.control.repeat
