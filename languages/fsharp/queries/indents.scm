; What goes below a sign or a word, with the comments before it
((_
  [
    "->"
    "<-"
    "="
    "do"
    "do!"
    "elif"
    "else"
    "finally"
    "if"
    "match"
    "match!"
    "then"
    "try"
  ] @anchor
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent) @_whole
  (#kind-eq? @_whole
    "additional_constr_defn" "declaration_expression" "do_expression" "elif_expression" "field_initializer"
    "for_expression" "fun_expression" "if_expression" "match_expression" "mutate_expression" "try_expression"
    "while_expression"))

(prefixed_expression
  .
  _ @anchor
  (_) @indent)

; A definition from its name on: what it takes and its sign can have lines of their own
(function_or_value_defn
  (function_declaration_left
    .
    _ @anchor
    (argument_patterns) @indent))

(function_or_value_defn
  [
    (function_declaration_left)
    (value_declaration_left)
  ] @anchor
  .
  ":"? @indent
  .
  (_)* @indent
  .
  "=" @indent
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent)

(method_or_prop_defn
  .
  _ @anchor
  [
    "="
    (_)
  ] @indent)

; `| a when b ->`, on as many lines as it takes
(rule
  .
  (_) @anchor
  "->" @indent
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent)

(rule
  "when" @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent)

; What has more than one thing below its sign
((_
  [
    "="
    "with"
  ] @anchor
  (_) @indent) @_whole
  (#kind-eq? @_whole
    "anon_type_defn" "delegate_type_defn" "enum_type_defn" "interface_implementation" "module_defn" "type_abbrev_defn"
    "type_extension_elements" "union_type_defn"))

; What a type has between braces is one level in from them, wherever they are
(record_type_defn
  "=" @anchor
  [
    "{"
    "}"
    (_)
  ] @indent)

((record_type_defn
  "{" @anchor
  [
    "}"
    (_)
  ] @indent)
  (#not-kind-eq? @indent "type_extension_elements"))

((record_type_defn
  (access_modifier) @anchor
  [
    "{"
    "}"
    (_)
  ] @indent)
  (#not-kind-eq? @indent "type_extension_elements"))

(union_type_case
  "of" @anchor
  (_) @indent)

; What has its own lines goes on in the ones below, until one is less deep
((_
  [
    "->"
    "<-"
    "="
    "do"
    "do!"
    "elif"
    "else"
    "finally"
    "then"
    "try"
  ] @anchor
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent @extend) @_whole
  (#kind-eq? @_whole
    "additional_constr_defn" "declaration_expression" "do_expression" "elif_expression" "field_initializer"
    "for_expression" "fun_expression" "if_expression" "mutate_expression" "try_expression" "while_expression")
  (#not-same-line? @anchor @extend))

((function_or_value_defn
  [
    (function_declaration_left)
    (value_declaration_left)
  ] @anchor
  .
  ":"?
  .
  (_)*
  .
  "=" @_sign
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent @extend)
  (#not-same-line? @_sign @extend))

((method_or_prop_defn
  .
  _ @anchor
  "=" @_sign
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent @extend)
  (#not-same-line? @_sign @extend))

((rule
  .
  (_) @anchor
  "->" @_sign
  .
  [
    (block_comment)
    (line_comment)
    (xml_doc)
  ]*
  .
  (_) @indent @extend)
  (#not-same-line? @_sign @extend))

((_
  [
    "="
    "with"
  ] @anchor
  (_) @indent @extend) @_whole
  (#kind-eq? @_whole
    "anon_type_defn" "enum_type_defn" "interface_implementation" "module_defn" "type_extension_elements"
    "union_type_defn")
  (#not-same-line? @anchor @extend))

((application_expression
  .
  (_) @_function
  (_) @_last
  .) @indent @extend
  (#not-same-line? @_function @_last))

(rules) @extend

[
  (anon_record_expression)
  (application_expression)
  (array_expression)
  (begin_end_expression)
  (brace_expression)
  (list_expression)
  (paren_expression)
  (paren_pattern)
  (primary_constr_args)
] @indent

(ce_expression
  "{" @anchor) @indent

; `{ a = 1`
; `  b = 2 }`
([
  (anon_record_expression
    .
    _
    .
    (_) @anchor)
  (array_expression
    .
    _
    .
    (_) @anchor)
  (brace_expression
    .
    _
    .
    (_) @anchor)
  (list_expression
    .
    _
    .
    (_) @anchor)
  (paren_expression
    .
    _
    .
    (_) @anchor)
  (paren_pattern
    .
    _
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor)
  (#not-kind-eq? @anchor "fun_expression" "function_expression" "object_expression" "with_field_expression"))

((record_type_defn
  "{" @_open
  .
  (record_fields) @align @anchor)
  (#same-line? @_open @anchor))

[
  ")"
  "]"
  "|]"
  "|}"
  "}"
  (begin_end_expression
    "end")
] @outdent

[
  "#else"
  "#endif"
  "#if"
] @margin

; What is left open
; The cases go under `match`
(ERROR
  "with" @extend)

(union_type_defn
  "=" @anchor
  (ERROR) @indent @extend)

; `let f` and what it takes, in the lines below
((ERROR
  "let" @_before
  .
  [
    (function_declaration_left)
    (identifier)
    (value_declaration_left)
  ] @opener) @indent @extend)

(ERROR
  [
    "->"
    "="
    "do"
    "elif"
    "else"
    "finally"
    "if"
    "of"
    "then"
    "try"
    "when"
  ] @indent @extend)

((ERROR
  [
    "("
    "["
    "[|"
    "{"
  ] @opener
  .
  (_) @anchor)
  @align @extend
  (#same-line? @opener @anchor))

; type A() =
;     interface B with
;         member
(ERROR
  "interface" @opener
  .
  (_)
  .
  "with" .) @indent @extend

; exception A of B with
;     member
(_
  (exception_definition)
  .
  (ERROR
    .
    "with" @indent @extend .))

(_
  (named_module
    (exception_definition) .)
  .
  (ERROR
    .
    "with" @indent @extend .))

; sprintf
;     "a"
((long_identifier_or_op) @indent @extend
  (#match? @indent "^(failwithf?|(e|k|ks|s)?printfn?)$"))

; { a with
;     b = c
((ERROR
  "{" @anchor
  "with" @align @indent.always @extend)
  (#same-line? @anchor @align))

[
  (block_comment)
  (triple_quoted_string)
] @opaque
