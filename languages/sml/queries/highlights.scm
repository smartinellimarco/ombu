; From Helix (MPL-2.0).

(vid) @variable

(wildcard_pat) @variable.builtin

; Modules and types
[
  (fctid)
  (sigid)
  (strid)
] @namespace

(tycon) @type

((tycon) @type.builtin
  (#any-of? @type.builtin "array"
    "bool" "char" "exn" "int" "list" "option" "order" "real" "ref" "string" "substring" "unit" "vector"
    "word"))

(tyvar) @type.parameter

((vid) @type.enum.variant
  (#match? @type.enum.variant "^[A-Z]"))

(conbind
  name: (vid) @type.enum.variant)

(exbind
  name: (vid) @type.enum.variant)

; Members and functions
(lab) @variable.other.member

(fmrule
  name: (_) @function)

(app_exp
  .
  (vid_exp
    (longvid
      (vid) @function
      .)))

(app_exp
  .
  (region_exp
    (vid_exp
      (longvid
        (vid) @function
        .))))

(valdesc
  .
  (vid) @function
  [
    (constrained_ty
      (fn_ty))
    (fn_ty)
  ])

(fmrule
  args: (vid_pat
    (longvid
      (vid) @variable.parameter)))

; Foreign functions
[
  "_address"
  "_build_const"
  "_command_line_const"
  "_const"
  "_export"
  "_import"
  "_prim"
  "_symbol"
] @keyword.directive

(attribute) @attribute

(foreign_exp
  "*" @constant.builtin)

(overload_dec
  name: (vid) @function)

; Regions of MLKit
(region) @label

(region_dec
  (vid) @label)

(constrained_ty
  property: (region) @type.builtin)

(effect
  "#" @operator)

(regions
  "`" @punctuation.special)

(regions
  [
    "atbot"
    "attop"
    "sat"
  ] @keyword.storage.modifier)

; Scripts of HOL
(theory_dec
  name: (strid) @namespace)

(theorem_dec
  name: (vid) @function)

(definition_dec
  name: (vid) @function)

(notation_dec
  name: (vid) @function)

(notation_dec
  "Type"
  name: (vid) @type)

(quote_dec
  name: (vid) @variable)

(quote_dec
  reader: (longvid
    (vid) @function
    .))

(finalise_dec
  name: (vid) @function)

(primitive_dec
  name: (vid) @function)

(script_attribute
  name: (vid) @attribute)

(script_attribute
  value: (longvid
    (vid) @variable))

(location_exp) @constant.macro

; Literals
(string_scon) @string

[
  (quotation_exp)
  (quoted_text)
] @string.special

(char_scon) @constant.character

(integer_scon) @constant.numeric.integer

(real_scon) @constant.numeric.float

(word_scon) @constant.numeric.integer

[
  (unit_exp)
  (unit_pat)
] @constant.builtin

((vid) @constant.builtin
  (#eq? @constant.builtin "nil"))

((vid) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((vid) @operator
  (#match? @operator "^[!%&$#+/:<=>?@~`^|*-]+$"))

(line_comment) @comment.line

(block_comment) @comment.block

; Keywords
[
  "End"
  "Finalise"
  "Proof"
  "QED"
  "Resume"
  "Termination"
  "and"
  "as"
  "do"
  "end"
  "in"
  "infix"
  "infixr"
  "let"
  "local"
  "nonfix"
  "of"
  "op"
  "rec"
  "sharing"
  "sig"
  "struct"
  "where"
  "with"
] @keyword

[
  "CoInductive"
  "Datatype"
  "Definition"
  "Inductive"
  "Overload"
  "Quote"
  "Theorem"
  "Triviality"
  "Type"
  "_overload"
  "abstype"
  "datatype"
  "eqtype"
  "exception"
  "functor"
  "prim_val"
  "signature"
  "structure"
  "type"
  "val"
  "withtype"
] @keyword.storage.type

[
  "fn"
  "fun"
] @keyword.function

[
  "andalso"
  "orelse"
] @keyword.operator

[
  "case"
  "else"
  "if"
  "then"
] @keyword.control.conditional

(case_exp
  "of" @keyword.control.conditional)

"while" @keyword.control.repeat

(constrained_ty
  "while" @keyword)

(iter_exp
  "do" @keyword.control.repeat)

[
  "handle"
  "raise"
] @keyword.control.exception

[
  "Ancestors"
  "Libs"
  "Theory"
  "include"
  "open"
] @keyword.control.import

; Signs
[
  "#"
  "##"
  "*"
  "->"
  "..."
  "="
  "=>"
  "|"
] @operator

[
  ","
  "."
  ":"
  ":>"
  ";"
] @punctuation.delimiter

[
  "#["
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
