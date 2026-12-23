; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; -------
; Basic identifiers
; -------

"?" @operator

(type_identifier) @type
(identifier) @variable
(field_identifier) @variable.other.member

; -------
; Operators
; -------

[
  "*"
  "->"
  "=>"
  "<="
  "="
  "=="
  "!"
  "!="
  "%"
  "%="
  "&"
  "&="
  "&&"
  "|"
  "|="
  "||"
  "^"
  "^="
  "*"
  "*="
  "-"
  "-="
  "+"
  "+="
  "/"
  "/="
  ">"
  "<"
  ">="
  ">>"
  "<<"
  "@"
  ".."
   ; variadic `...` in extern fn signatures
] @operator

; -------
; Paths
; -------

(use_declaration
  argument: (identifier) @namespace)
(use_wildcard
  (identifier) @namespace)

(mod_item
  name: (identifier) @namespace)
(scoped_use_list
  path: (identifier)? @namespace)
(use_list
  (identifier) @namespace)
(use_as_clause
  path: (identifier)? @namespace
  alias: (identifier) @namespace)

; -------
; Types
; -------

((type_arguments (type_identifier) @constant)
 (#match? @constant "^[A-Z][A-Z0-9_]+$"))
(const_parameter
  name: (identifier) @constant)
; `_` placeholder token in any pattern position:
; `let _ =`, `match { _ => }`, `|_|`, `fn f(_: T)`, `(_, _)`, `[_, x]`
("_" @variable.builtin)
; `_` in `Vec<_>`
((type_arguments (type_identifier) @variable.builtin)
 (#eq? @variable.builtin "_"))
; `_` in `Rc<[_]>`
((array_type (type_identifier) @variable.builtin)
 (#eq? @variable.builtin "_"))

; ---
; Primitives
; ---

(primitive_type) @type.builtin
(boolean_literal) @constant.builtin.boolean
(numeric_literal) @constant.numeric.integer

[
  (string_literal)
] @string

; -------
; Comments
; -------

(line_comment) @comment.line

; Doc Comments

; ---
; Extraneous
; ---

(field_initializer
  (field_identifier) @variable.other.member)
(shorthand_field_initializer
  (identifier) @variable.other.member)
(shorthand_field_identifier) @variable.other.member

; ---
; Punctuation
; ---

[
  "::"
  "."
  ";"
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "#"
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

(closure_parameters
  "|" @punctuation.bracket)

; ---
; Variables
; ---

(let_declaration
  pattern: [
    ((identifier) @variable)
    ((tuple_pattern
      (identifier) @variable))
  ])

; It needs to be anonymous to not conflict with `call_expression` further below.
(_
 value: (field_expression
  value: (identifier)? @variable
  field: (field_identifier) @variable.other.member))

(parameter
  pattern: (identifier) @variable.parameter)
(closure_parameters
  (identifier) @variable.parameter)
; `|(a, b)|`

; Mutable variables

(let_declaration
  (mutable_specifier)
  pattern: (identifier) @variable.mutable)
(mut_pattern
  (mutable_specifier)
  (identifier) @variable.mutable)

(parameter
  (mutable_specifier)
  pattern: (identifier) @variable.parameter.mutable)

((mut_pattern
  (identifier) @variable.parameter.mutable)
  (#has-ancestor? @variable.parameter.mutable "parameter" "closure_parameters"))

; -------
; Keywords
; -------

[
  "match"
  "if"
  "else"
] @keyword.control.conditional

[
  "while"
  "loop"
] @keyword.control.repeat

(break_expression "break" @keyword.control.repeat)
(continue_expression "continue" @keyword.control.repeat)

[
  "return"
] @keyword.control.return

"use" @keyword.control.import
(use_as_clause "as" @keyword.control.import)

[
  (crate)
  (super)
  "as"
  "for"
] @keyword

[
  "impl"
  "mod"
  "trait"
] @keyword.storage.type

(mod_item "mod" @keyword.control.import !body)

[
  "default"
  "extern"
  "pub"
] @keyword.storage.modifier

(for_expression
  [
    "for"
    "in"
  ] @keyword.control.repeat)

[
  "struct"
  "enum"
  "type"
] @keyword.storage.type

"let" @keyword.storage.type
"fn" @keyword.function

(mutable_specifier) @keyword.storage.modifier.mut

[
  "static"
  "const"
  "ref"
  "move"
] @keyword.storage.modifier

; ---
; Remaining Paths
; ---

(scoped_identifier
  path: (identifier)? @namespace
  name: (identifier) @namespace)
(scoped_type_identifier
  path: (identifier) @namespace)

; -------
; Functions
; -------

; highlight `baz` in `any_function(foo::bar::baz)` as function
; This generically works for an unlimited number of path segments:
;
; - `f(foo::bar)`
; - `f(foo::bar::baz)`
; - `f(foo::bar::baz::quux)`
;
; We know that in the above examples, the last component of each path is a function
; as the only other valid thing (following Rust naming conventions) would be a module at
; that position, however you cannot pass modules as arguments
(call_expression
  function: _
  arguments: (arguments
    (scoped_identifier
      path: _
      name: (identifier) @function)))

(call_expression
  function: [
    ((identifier) @function)
    (scoped_identifier
      name: (identifier) @function)
    ; method call `obj.method()` — consistent with the generic_function case below
    (field_expression
      field: (field_identifier) @function.method)
  ])
(generic_function
  function: [
    ((identifier) @function)
    (scoped_identifier
      name: (identifier) @function)
    (field_expression
      field: (field_identifier) @function.method)
  ])

; -------
; Guess Other Types
; -------
; Other PascalCase identifiers are assumed to be structs.

((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]*$"))

; ---
; PascalCase identifiers in call_expressions (e.g. `Ok()`)
; are assumed to be enum constructors.
; ---

(call_expression
  function: [
    ((identifier) @constructor
      (#match? @constructor "^[A-Z]"))
    (scoped_identifier
      name: ((identifier) @constructor
        (#match? @constructor "^[A-Z]")))
  ])

(enum_variant (identifier) @type.enum.variant)

; -------
; Constructors
; -------
; TODO: this is largely guesswork, remove it once we get actual info from locals.scm or r-a

(struct_expression
  name: (type_identifier) @constructor)

(struct_pattern
  type: [
    ((type_identifier) @constructor)
    (scoped_type_identifier
      name: (type_identifier) @constructor)
  ])
(match_pattern
  ((identifier) @constructor) (#match? @constructor "^[A-Z]"))
(or_pattern
  ((identifier) @constructor)
  ((identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

; A name of a type is a variant of it: `Color::Red`, wherever it is.
((scoped_identifier
  path: [
    (identifier) @type
    (scoped_identifier
      name: (identifier) @type)
  ]
  name: (identifier) @type.enum.variant)
  (#match? @type "^[A-Z]")
  (#match? @type.enum.variant "^[A-Z].*[a-z]"))

((struct_pattern
  type: (scoped_type_identifier
    path: [
      (identifier) @type
      (scoped_identifier
        name: (identifier) @type)
    ]
    name: (type_identifier) @type.enum.variant))
  (#match? @type "^[A-Z]"))

((struct_expression
  name: (scoped_type_identifier
    path: [
      (identifier) @type
      (scoped_identifier
        name: (identifier) @type)
    ]
    name: (type_identifier) @type.enum.variant))
  (#match? @type "^[A-Z]"))

(match_pattern
  (scoped_identifier
    name: (identifier) @constant
    (#match? @constant "^[A-Z_]+$")))

; ---
; Macros
; ---

(inner_attribute_item "!" @punctuation.bracket)
(attribute
  [
    (identifier) @attribute
    (scoped_identifier
      name: (identifier) @attribute)
  ]
  (token_tree (identifier) @attribute)?)

(inner_attribute_item) @attribute

(macro_invocation
  macro: [
    ((identifier) @function.macro)
    (scoped_identifier
      name: (identifier) @function.macro)
  ]
  "!" @function.macro)

"macro" @keyword.function

(macro_definition
  name: (identifier) @function.macro)

(metavariable) @variable.parameter

((metavariable) @variable.builtin
  (#any-of? @variable.builtin "$callsite" "$defsite"))

(fragment_specifier) @type

[
  (token_repetition)
  (token_repetition_pattern)
] @punctuation.delimiter

(token_repetition
  [
    "$"
    "("
    ")"
    "*"
    "+"
    "?"
  ] @punctuation.special)

(token_repetition_pattern
  [
    "$"
    "("
    ")"
    "*"
    "+"
    "?"
  ] @punctuation.special)

(attribute
  (identifier) @attribute
  arguments: (token_tree (identifier) @type)
  (#eq? @attribute "derive")
)

; ---
; Prelude
; ---

((identifier) @type.enum.variant
 (#any-of? @type.enum.variant "Some" "None" "Ok" "Err"))

(call_expression
  (identifier) @function.builtin
  (#any-of? @function.builtin
    "drop"
    "size_of"
    "size_of_val"
    "align_of"
    "align_of_val"))

((type_identifier) @type.builtin
 (#any-of?
    @type.builtin
    "Send"
    "Sized"
    "Sync"
    "Unpin"
    "Drop"
    "Fn"
    "FnMut"
    "FnOnce"
    "AsMut"
    "AsRef"
    "From"
    "Into"
    "DoubleEndedIterator"
    "ExactSizeIterator"
    "Extend"
    "IntoIterator"
    "Iterator"
    "Option"
    "Result"
    "Clone"
    "Copy"
    "Debug"
    "Default"
    "Eq"
    "Hash"
    "Ord"
    "PartialEq"
    "PartialOrd"
    "ToOwned"
    "Box"
    "String"
    "ToString"
    "Vec"
    "FromIterator"
    "TryFrom"
    "TryInto"))

; What is of Cairo

(function
  name: (identifier) @function)

(shortstring_literal) @string

(negative_literal
  "-" @constant.numeric.integer)

(snapshot_type
  "@" @operator)

[
  (nopanic)
  (ref_specifier)
] @keyword.storage.modifier

(function
  "implicits" @keyword.storage.modifier)

(impl_item
  "of" @keyword)

(impl_item
  .
  (identifier) @type)

(constrained_type_parameter
  [
    "+"
    "-"
  ] @operator)

(constrained_type_parameter
  "impl" @keyword.storage.type)

(external_function_item
  (extern) @keyword.storage.modifier)

(line_comment) @comment.line

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))
