; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

; `; inherits: c` at the top
((program
  .
  (comment)*
  .
  (comment) @keyword.control.import)
  (#match? @keyword.control.import "^;+ *inherits *:"))

((program
  .
  (comment)*
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^;+ *extends *$"))

(named_node
  name: (identifier) @tag)

(named_node
  supertype: (identifier) @type)

(missing_node
  name: (identifier) @tag)

(field_definition
  name: (identifier) @variable.other.member)

(negated_field
  "!" @operator
  (identifier) @variable.other.member)

(capture) @label

(predicate
  [
    "#"
    name: (identifier)
    type: (predicate_type)
  ] @function.builtin)

(parameters
  (identifier) @string.special.symbol)

((parameters
  (identifier) @constant.numeric)
  (#match? @constant.numeric "^[-+]?[0-9]+(\\.[0-9]+)?$"))

(string) @string

(escape_sequence) @constant.character.escape

"_" @constant.builtin

"MISSING" @keyword

[
  "."
  (quantifier)
] @operator

[
  "/"
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket
