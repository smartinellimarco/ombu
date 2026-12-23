; From Helix (MPL-2.0).

(identifier) @variable

(app
  fn: (identifier) @function)

; A pattern with arguments is a constructor
[
  (match_alt
    pattern: (app
      fn: (identifier) @type.enum.variant))
  (match_alt
    pattern: (app
      fn: (app
        fn: (identifier) @type.enum.variant)))
  (match_alt
    pattern: (app
      fn: (app
        fn: (app
          fn: (identifier) @type.enum.variant))))
]

; A name can be a whole path: its last part says what it is
((identifier) @type
  (#match? @type "^([^.]+[.])*[A-Z][^.]*$"))

((identifier) @type.builtin
  (#any-of? @type.builtin "Array"
    "Bool" "ByteArray" "Char" "Empty" "Except" "Fin" "Float" "Float32" "IO" "Int" "Int16" "Int32" "Int64"
    "Int8" "List" "Nat" "Option" "PUnit" "Prod" "String" "Sum" "Thunk" "UInt16" "UInt32" "UInt64" "UInt8"
    "USize" "Unit" "ℂ" "ℕ" "ℚ" "ℝ" "ℤ"))

[
  (bot_const)
  (empty_const)
  (prop_const)
  (sort_const)
  (top_const)
  (type_const)
] @type.builtin

(type_const
  (identifier) @type.parameter)

(sort_const
  (identifier) @type.parameter)

(universe
  name: (identifier) @type.parameter)

; What a declaration names
(abbrev
  name: (identifier) @function)

(axiom
  name: (identifier) @function)

(constant
  name: (identifier) @function)

(def
  name: (identifier) @function)

(instance
  name: (identifier) @function)

(opaque
  name: (identifier) @function)

(theorem
  name: (identifier) @function)

(where_aux_def
  name: (identifier) @function)

(inductive
  name: (identifier) @type)

(structure
  name: (identifier) @type)

(ctor_alt
  name: (identifier) @type.enum.variant)

(ctor
  name: (identifier) @constructor)

(dot_ident
  name: (identifier) @type.enum.variant)

(field
  name: (identifier) @variable.other.member)

(struct_field
  name: (identifier) @variable.other.member)

(proj
  field: (identifier) @variable.other.member)

(proj
  field: (num_lit) @variable.other.member)

[
  (explicit_binder
    name: (identifier) @variable.parameter)
  (implicit_binder
    name: (identifier) @variable.parameter)
  (instance_binder
    name: (identifier) @variable.parameter)
  (strict_implicit_binder
    name: (identifier) @variable.parameter)
]

(binders
  (identifier) @variable.parameter)

[
  (end
    name: (identifier) @namespace)
  (export
    namespace: (identifier) @namespace)
  (import
    name: (identifier) @namespace)
  (namespace
    name: (identifier) @namespace)
  (open
    namespace: (identifier) @namespace)
  (section
    name: (identifier) @namespace)
]

(attributes
  name: (identifier) @attribute)

(attribute_cmd
  name: (identifier) @attribute)

(set_option
  name: (identifier) @variable.other.member)

; Tactics
((identifier) @function.builtin
  (#has-ancestor? @function.builtin "by")
  (#any-of? @function.builtin "all_goals"
    "any_goals" "apply" "assumption" "aesop" "bound" "by_contra" "calc" "change" "clear" "congr"
    "constructor" "contradiction" "contrapose" "conv" "decide" "done" "dsimp" "erw" "exact"
    "exact_mod_cast" "exacts" "exfalso" "ext" "field_simp" "first" "fun_prop" "funext" "gcongr"
    "generalize" "grind" "group" "infer_instance" "injection" "interval_cases" "intro" "intros" "left"
    "linarith" "linear_combination" "module" "native_decide" "next" "nlinarith" "noncomm_ring" "norm_cast"
    "norm_num" "nth_rewrite" "omega" "positivity" "push_cast" "push_neg" "rcases" "refine" "rename_i"
    "repeat" "revert" "rfl" "rewrite" "right" "ring" "ring_nf" "rintro" "rw" "rwa" "simp" "simp_all"
    "simp_rw" "simpa" "skip" "specialize" "split" "subst" "swap" "symm" "tauto" "trans" "trivial" "unfold"
    "use"))

; The grammar reads the loops and the exits of `do` as calls
((identifier) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "break" "continue" "for" "in" "repeat" "while")
  (#not-has-ancestor? @keyword.control.repeat "by"))

((identifier) @keyword.control.conditional
  (#eq? @keyword.control.conditional "unless"))

((identifier) @keyword.control.return
  (#eq? @keyword.control.return "return"))

((identifier) @keyword.control.exception
  (#any-of? @keyword.control.exception "catch" "finally" "try"))

[
  "by"
  "deriving"
  "do"
  "exists"
  "extends"
  "from"
  "generalizing"
  "have"
  "haveI"
  "show"
  "suffices"
  "using"
  "with"
  "where"
  "cases"
  "induction"
  "by_cases"
  "case"
  "obtain"
] @keyword

[
  "else"
  "if"
  "match"
  "then"
] @keyword.control.conditional

[
  "for"
  "in"
] @keyword

(big_op_binder
  "in" @keyword.operator)

[
  "export"
  "import"
  "open"
] @keyword.control.import

[
  "abbrev"
  "axiom"
  "class"
  "constant"
  "inductive"
  "instance"
  "let"
  "letI"
  "opaque"
  "structure"
  "universe"
  "universes"
  "variable"
  "set"
] @keyword.storage.type

[
  "def"
  "example"
  "fun"
  "lemma"
  "theorem"
] @keyword.function

[
  "end"
  "namespace"
  "section"
  (mutual)
] @keyword

[
  (decl_modifiers)
  (meta)
  (public)
  (all)
  "local"
  "mut"
  "rec"
  "scoped"
  "priority"
] @keyword.storage.modifier

[
  "add_decl_doc"
  "alias"
  "attribute"
  "builtin_initialize"
  "declare_syntax_cat"
  "elab_rules"
  "grind_pattern"
  "infix"
  "infixl"
  "infixr"
  "initialize"
  "initialize_simps_projections"
  "library_note"
  "macro"
  "macro_rules"
  "notation"
  "postfix"
  "prefix"
  "register_builtin_option"
  "register_error_explanation"
  "register_option"
  "set_option"
  "syntax"
  "unif_hint"
  "behavior"
  "assert_exists"
  "assert_not_exists"
  "assert_not_imported"
  "check_assertions"
  "recommended_spelling"
  (moduleTk)
  (prelude)
] @keyword.directive

[
  "#check"
  "#check_failure"
  "#eval"
  "#exit"
  "#print"
  "#print_axioms"
  "#reduce"
  "#synth"
  "#version"
] @keyword.directive

(sorry) @keyword.control.exception

; Literals
[
  (raw_string)
  (str_lit)
] @string

(interpolated_str) @string

(char_lit) @constant.character

(escape_sequence) @constant.character.escape

(num_lit) @constant.numeric.integer

(scientific_lit) @constant.numeric.float

[
  (false_const)
  (true_const)
] @constant.builtin.boolean

[
  (name_lit)
  (name_lit
    name: (identifier) @string.special.symbol)
] @string.special.symbol

[
  (goal_const)
  (hole)
  (named_hole)
  (synth_hole)
] @variable.builtin

; Signs
[
  "!"
  "!="
  "$"
  "%"
  "&"
  "&&"
  "&&&"
  "*"
  "+"
  "++"
  "+ᵥ"
  "-"
  "->"
  "-ᵥ"
  "/"
  "//"
  "::ᵣ"
  "::ₘ"
  ":="
  "<"
  "<$>"
  "<&&>"
  "<&>"
  "<*>"
  "<-"
  "<->"
  "<;>"
  "<<"
  "<<<"
  "<="
  "<|"
  "<|>"
  "<||>"
  "="
  "=<<"
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  "@"
  "@&"
  "^"
  "^^^"
  "|>"
  "||"
  "|||"
  "~"
  "¬"
  "×"
  "×'"
  "×ˢ"
  "×ₗ"
  "ˣ"
  "Π"
  "Σ"
  "Σ'"
  "λ"
  "ᵀ"
  "ᵐᵒᵖ"
  "ᵒᵈ"
  "ᵒᵖ"
  "ᶜ"
  "†"
  "•"
  "‹"
  "›"
  "⁺"
  "⁻¹"
  "⁻¹'"
  "←"
  "↑"
  "→"
  "→*"
  "→+"
  "→+*"
  "→ᵃ"
  "→ₐ"
  "→ₑ"
  "→ₑ*"
  "→ₑ+"
  "→ₒ"
  "→ₗ"
  "→ₙ*"
  "→ₙ+"
  "→ₙ+*"
  "↓"
  "↔"
  "↠"
  "↥"
  "↦"
  "↪"
  "↪*"
  "↪+"
  "↪+*"
  "↪o"
  "↾"
  "⇑"
  "⇒"
  "⇔"
  "⇨"
  "∀"
  "∀ᵐ"
  "∂"
  "∃"
  "∃ᵐ"
  "∆"
  "∈"
  "∉"
  "∏"
  "∐"
  "∑"
  "∗"
  "∘"
  "∘ₗ"
  "∙"
  "∣"
  "∤"
  "∧"
  "∨"
  "∩"
  "∪"
  "∫"
  "∫⁻"
  "≃"
  "≃*"
  "≃+"
  "≃+*"
  "≃ᵃ"
  "≃ᵤ"
  "≃ₐ"
  "≃ₒ"
  "≃ₗ"
  "≃ₘ"
  "≅"
  "≈"
  "≉"
  "≌"
  "≍"
  "≠"
  "≡"
  "≢"
  "≤"
  "≥"
  "≪≫"
  "≫"
  "≺"
  "≼"
  "⊂"
  "⊃"
  "⊆"
  "⊇"
  "⊑"
  "⊒"
  "⊓"
  "⊔"
  "⊕"
  "⊕ₗ"
  "⊗"
  "⊗ₖ"
  "⊗ₛ"
  "⊗ₜ"
  "⊙"
  "⊚"
  "⊛"
  "⊞"
  "⊠"
  "⊣"
  "⊨"
  "⊻"
  "⊼"
  "⋀"
  "⋁"
  "⋂"
  "⋃"
  "⋆"
  "⋖"
  "⋗"
  "⋙"
  "⌉₊"
  "⌋₊"
  "▸"
  "◁"
  "◫"
  "✝"
  "⟶"
  "⟹"
  "⥤"
  "⨁"
  "⨂"
  "⨅"
  "⨆"
  "⨍"
  "⨯"
  "⬝"
  "⬝ᵥ"
  "￢"
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
  "|"
] @punctuation.delimiter

[
  "#["
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  "⟨"
  "⟩"
  "@["
] @punctuation.bracket

(attributes
  [
    "@["
    "]"
  ] @attribute)

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

[
  "`"
  "``"
  "?"
  ".{"
  "..."
] @operator

(cdot) @punctuation.special

(block_comment) @comment.block

(line_comment) @comment.line

[
  (doc_comment)
  (module_doc_comment)
] @comment.block.documentation

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/-!"))
