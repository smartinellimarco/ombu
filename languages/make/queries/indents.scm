; Changed from Helix (MPL-2.0).

; A line that ends in \ goes on in the one below
[
  (VPATH_assignment)
  (bsd_directive)
  (condition)
  (define_directive)
  (function_call)
  (include_directive)
  (load_directive)
  (rule)
  (shell_assignment)
  (shell_function)
  (variable_assignment)
  (vpath_directive)
] @indent

(bsd_for
  value: (text) @indent)

; A command that is all in a variable
((recipe_line) @indent
  (#match? @indent "^@?\\$([({][^(){}]*[)}]|\\w)[ \t]*(\\\\|$)"))

"endef" @outdent

(function_call
  [
    ")"
    "}"
  ] @outdent)

(shell_function
  [
    ")"
    "}"
  ] @outdent)

; What a conditional has can be in it or where it is, and the ones among recipes aren't in the rule
((conditional) @outdent
  (#has-ancestor? @outdent "recipe"))

(conditional
  [
    "endif" @align
    (else_directive
      "else" @align)
    (elsif_directive
      "else" @align)
  ]) @anchor

[
  (makefile
    (recipe) @extend .)
  (rule
    (recipe)) @extend
]

; What is after an `else` goes as what is before it
((conditional
  condition: (_)
  .
  (comment)*
  .
  consequence: (_) @anchor
  [
    (else_directive
      !consequence)
    (elsif_directive
      !consequence)
    (else_directive
      "else"
      .
      consequence: (_) @_first)
    (elsif_directive
      condition: (_)
      .
      consequence: (_) @_first)
  ] @align)
  (#not-kind-eq? @anchor "recipe")
  (#not-kind-eq? @_first "conditional"))

((conditional
  condition: (_)
  .
  (comment)*
  .
  consequence: (_) @anchor
  (else_directive
    "else"
    .
    consequence: (conditional
      condition: (_)
      .
      consequence: (_) @align)))
  (#not-kind-eq? @anchor "recipe"))

; A directive of BSD make is at the margin, and the lines of a recipe below it are of the rule above
[
  ".elif"
  ".else"
  ".endfor"
  ".endif"
  ".error"
  ".export"
  ".for"
  ".if"
  ".include"
  ".undef"
] @margin

[
  (bsd_conditional
    ".if" @anchor
    (recipe_line) @indent)
  (bsd_elif
    ".elif" @anchor
    (recipe_line) @indent)
  (bsd_else
    ".else" @anchor
    (recipe_line) @indent)
  (bsd_for
    ".for" @anchor
    (recipe_line) @indent)
]

([
  (bsd_conditional
    ".endif" @anchor)
  (bsd_for
    ".endfor" @anchor)
]
  .
  (recipe) @indent)

; What is left open
(rule
  [
    "!"
    "&:"
    "&::"
    ":"
    "::"
    (prerequisites)
  ] @indent @extend .)
