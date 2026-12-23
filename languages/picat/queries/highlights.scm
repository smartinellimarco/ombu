; From Helix (MPL-2.0).

(variable) @variable

(atom) @string.special.symbol

(parameters
  (variable) @variable.parameter)

((variable) @variable.builtin
  (#eq? @variable.builtin "_"))

[
  (import_declaration
    (atom) @namespace)
  (module_declaration
    (atom) @namespace)
]

[
  (action_rule
    name: (atom) @function)
  (function_fact
    name: (atom) @function)
  (function_rule
    name: (atom) @function)
  (nonbacktrackable_predicate_rule
    name: (atom) @function)
  (predicate_fact
    name: (atom) @function)
  (predicate_rule
    name: (atom) @function)
]

(function_call
  function: (atom) @function)

(function_call
  function: (atom) @function.builtin
  (#any-of? @function.builtin "abs"
    "all_different" "all_distinct" "append" "apply" "arity" "assign" "atom" "atomic" "attr_var" "avg"
    "bagof" "call" "ceiling" "char" "chr" "clear" "compare_terms" "copy_term" "count_all" "delete" "digit"
    "exit" "find_all" "findall" "first" "flatten" "float" "floor" "foldl" "freeze" "functor" "get"
    "get_attr" "ground" "halt" "has_key" "head" "heap_is_empty" "heap_pop" "heap_push" "heap_top" "insert"
    "insert_all" "integer" "keys" "last" "len" "length" "list" "lowercase" "map" "max" "maxof" "member"
    "membchk" "min" "minof" "name" "new_array" "new_list" "new_map" "new_set" "new_struct" "nonvar"
    "number" "open" "ord" "parse_term" "post_event" "print" "printf" "println" "prod" "put" "put_attr"
    "read_file_lines" "read_int" "read_line" "real" "remove_dups" "reverse" "round" "select" "size" "slice"
    "solve" "solve_all" "sort" "split" "sqrt" "string" "struct" "subsumes" "sum" "tail" "time" "to_array"
    "to_codes" "to_float" "to_int" "to_list" "to_lowercase" "to_string" "to_uppercase" "truncate"
    "uppercase" "values" "var" "write" "writef" "writeln" "zip"))

(term_constructor
  "$" @punctuation.special)

[
  "else"
  "elseif"
  "if"
  "then"
] @keyword.control.conditional

[
  "do"
  "foreach"
  "while"
] @keyword.control.repeat

(iterator
  "in" @keyword.control.repeat)

[
  "end"
  "once"
] @keyword

(foreach_statement
  "end" @keyword.control.repeat)

(while_statement
  "end" @keyword.control.repeat)

(if_statement
  "end" @keyword.control.conditional)

"import" @keyword.control.import

"module" @keyword.storage.type

[
  "index"
  "private"
  "table"
] @keyword.directive

"throw" @keyword.control.exception

[
  "fail"
  "false"
  "true"
] @constant.builtin.boolean

[
  (index_mode)
  (table_mode)
] @constant.builtin

; Literals
(string) @string

(integer) @constant.numeric.integer

(real) @constant.numeric.float

; Signs
[
  "!"
  "!="
  "!=="
  "#!="
  "#/\\"
  "#<"
  "#<="
  "#<=>"
  "#="
  "#=<"
  "#=>"
  "#>"
  "#>="
  "#\\/"
  "#^"
  "#~"
  "&&"
  "*"
  "**"
  "+"
  "++"
  "-"
  "-->"
  "->"
  ".."
  "/"
  "//"
  "/<"
  "/>"
  "/\\"
  "::"
  ":="
  "<"
  "<<"
  "<="
  "="
  "=.."
  "=:="
  "=<"
  "=="
  "=>"
  ">"
  ">="
  ">>"
  "?=>"
  "@"
  "@<"
  "@<="
  "@=<"
  "@>"
  "@>="
  "\\+"
  "\\/"
  "^"
  "||"
  "~"
] @operator

[
  "bound"
  "div"
  "in"
  "is"
  "mod"
  "not"
  "notin"
  "rem"
] @keyword.operator

[
  ","
  "."
  ":"
  ";"
  "|"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
