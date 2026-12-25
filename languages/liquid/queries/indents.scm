; What a tag holds comes after its first `%}`
[
  (capture_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (case_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (comment
    [
      "%}"
      "-%}"
    ] @anchor)
  (doc
    [
      "%}"
      "-%}"
    ] @anchor)
  (for_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (form_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (if_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (ifchanged_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (javascript_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (paginate_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (style_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (stylesheet_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (tablerow_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (unless_statement
    [
      "%}"
      "-%}"
    ] @anchor)
  (when_clause
    [
      "%}"
      "-%}"
    ] @anchor)
] @indent.always

; In a {% liquid %} there is none
([
  (capture_statement)
  (case_statement)
  (comment)
  (doc)
  (for_statement)
  (form_statement)
  (if_statement)
  (ifchanged_statement)
  (javascript_statement)
  (paginate_statement)
  (style_statement)
  (stylesheet_statement)
  (tablerow_statement)
  (unless_statement)
  (when_clause)
] @indent.always
  (#not-match? @indent.always "^\\{%"))

(case_statement
  (else_clause) @indent.always)

; What goes on below in an `{% elsif` is at the level of the block
(elsif_clause
  "{%" @opener)

; {% endif %}, and in {% liquid %}, endif
(_
  "{%" @outdent
  .
  [
    "endcapture"
    "endcase"
    "endcomment"
    "enddoc"
    "endfor"
    "endform"
    "endif"
    "endifchanged"
    "endjavascript"
    "endpaginate"
    "endstyle"
    "endstylesheet"
    "endtablerow"
    "endunless"
  ])

[
  "endcapture"
  "endcase"
  "endcomment"
  "endfor"
  "endform"
  "endif"
  "endifchanged"
  "endpaginate"
  "endtablerow"
  "endunless"
] @outdent

; The one of a case goes as deep as its when
(_
  alternative: [
    (else_clause)
    (elsif_clause)
  ] @outdent
  (#not-has-parent? @outdent "case_statement"))

[
  (comment_text)
  (raw_content)
] @opaque

; What is left open
(ERROR
  [
    "capture"
    "case"
    "comment"
    "doc"
    "for"
    "form"
    "if"
    "ifchanged"
    "javascript"
    "liquid"
    "paginate"
    "render"
    "style"
    "stylesheet"
    "tablerow"
    "unless"
    "when"
  ] @opener) @indent @extend

(ERROR
  (when_clause) @extend
  .)

(ERROR
  (when_clause) @_before
  .
  (else_clause) @indent @extend
  .)

(ERROR
  [
    (else_clause)
    (elsif_clause)
  ] @outdent)

(doc_example
  (code) @opaque)
