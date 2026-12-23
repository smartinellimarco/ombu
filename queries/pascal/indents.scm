; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arrInitializer)
  (asm)
  (block)
  (case)
  (declClass)
  (declConsts)
  (declEnum)
  (declIntf)
  (declTypes)
  (declUses)
  (declVars)
  (recInitializer)
  (repeat)
  (try)
] @indent

(declArgs) @indent

(exprCall
  "(" @anchor) @indent

(exprBrackets) @indent

(exprParens) @indent

; A body of one statement, in the line after then, else or do
((if
  (kThen) @anchor
  then: (_) @indent)
  (#not-kind-eq? @indent "block"))

((ifElse
  (kThen) @anchor
  then: (_) @indent)
  (#not-kind-eq? @indent "block"))

((ifElse
  (kElse) @anchor
  else: (_) @indent)
  (#not-kind-eq? @indent "block" "if" "ifElse"))

((for
  (kDo) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((foreach
  (kDo) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((while
  (kDo) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((with
  (kDo) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((exceptionHandler
  (kDo) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((caseCase
  label: (_) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

((kEnd) @outdent
  (#not-has-parent? @outdent "library" "program" "unit"))

[
  (kExcept)
  (kFinally)
  (kUntil)
  ")"
  "]"
] @outdent

(case
  (kElse) @outdent)

(declSection
  [
    (kPrivate)
    (kProtected)
    (kPublic)
    (kPublished)
    (kStrict)
  ] @outdent)

[
  (comment)
  (literalString)
] @opaque
