; From Helix (MPL-2.0).

(mathsymbol) @variable

[
  (constant)
  (constant
    (mathsymbol))
] @constant

(typecode
  (constant) @type.builtin)

(variable
  (mathsymbol) @variable)

; Labels: hypotheses, axioms and theorems
[
  (essential_stmt
    (label) @label)
  (floating_stmt
    (label) @label)
]

[
  (axiom_stmt
    (label) @function)
  (provable_stmt
    (label) @function)
]

[
  (compressed_proof
    (label) @function)
  (uncompressed_proof
    (label) @function)
]

(compressed_proof_block) @string.special

[
  "$c"
  "$d"
  "$e"
  "$f"
  "$v"
] @keyword.storage.type

[
  "$a"
  "$p"
] @keyword.function

"$=" @keyword.operator

[
  "$["
  "$]"
] @keyword.control.import

(filename) @string.special.path

(filename
  (mathsymbol) @string.special.path)

"$." @punctuation.delimiter

[
  "${"
  "("
  ")"
  "$}"
] @punctuation.bracket

(comment) @comment.block
