; inherits: _semicolon
[
  (asm_block)
  (block)
  (case_statement)
  (class_type)
  (const_section)
  (exports_clause)
  (finalization_section)
  (helper_type)
  (initialization_section)
  (interface_type)
  (label_section)
  (property_declaration)
  (record_type)
  (repeat_statement)
  (try_statement)
  (type_section)
  (uses_clause)
  (var_section)
] @indent

(call_expression
  (arguments
    "(" @anchor)) @indent

(index_expression) @indent

; A procedure inside of another, with the comments before it, and what is said of one in the lines after its heading
(procedure_definition
  .
  _ @anchor
  (procedure_definition) @indent)

(procedure_definition
  .
  _ @anchor
  (comment)+ @indent
  .
  (procedure_definition))

(_
  [
    "constructor"
    "destructor"
    "function"
    "operator"
    "procedure"
  ] @anchor
  (modifier) @indent)

; A value in the lines after its name
(_
  [
    "="
    ":="
  ] @anchor
  value: (_) @indent)

(if_statement
  "if" @anchor
  condition: (_) @indent)

(while_statement
  "while" @anchor
  condition: (_) @indent)

; The rest of an expression goes under where it starts: `if a and`
(_
  condition: (binary_expression) @align @anchor)

(assignment
  left: (_) @anchor
  right: (_) @indent)

; The other branches of a conditional that has the value
((assignment
  ":=" @anchor
  right: (_) @_value)
  .
  (preproc_rest) @indent
  (#not-same-line? @anchor @_value))

(const_declaration
  "=" @anchor
  (modifier) @indent)

(assignment
  right: (binary_expression) @align @anchor)

; A body of one statement, in the line after then, else or do
((if_statement
  "then" @anchor
  consequence: (_) @indent)
  (#not-kind-eq? @indent "block"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "block" "if_statement"))

((_
  "do" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block"))

(case_arm
  ":" @anchor
  body: (_) @indent)

; The one of the file closes nothing
("end" @outdent
  (#not-has-parent? @outdent "source_file"))

[
  "until"
  ")"
  "]"
  (except_clause)
  (finally_clause)
  (case_else)
  (except_else)
  (visibility)
] @outdent

(preproc_directive) @aside

; An {$endif} goes where its {$ifdef} is
((preproc_directive) @opener
  (#match? @opener "^(\\{|\\(\\*)\\$([iI][fF]|[eE][lL][sS][eE])")
  (#not-match? @opener "[iI][fF][eE][nN][dD]"))

((preproc_directive) @closer
  (#match? @closer "^(\\{|\\(\\*)\\$([eE][lL][sS][eE]|[eE][nN][dD][iI][fF]|[iI][fF][eE][nN][dD])"))

; What is left open
(ERROR
  [
    "asm"
    "begin"
    "interface"
    "object"
    "record"
    "repeat"
    "try"
  ] @opener) @indent @extend

(ERROR
  [
    ":"
    ":="
    "="
    "do"
    "else"
    "not"
    "of"
    "private"
    "protected"
    "public"
    "published"
    "uses"
  ] @indent @extend)

(ERROR
  [
    "except"
    "finally"
  ] @outdent)

(ERROR
  (binary_expression) @align @anchor)

(ERROR
  (_) @opener @anchor
  .
  [
    "*"
    "+"
    "-"
    "/"
    "and"
    "or"
  ] @align @extend)

; Nothing says yet what they hold
[
  (class_type
    [
      "class"
      "object"
    ] @indent @extend .)
  (class_type
    (ancestors) @indent @extend .)
  (exception_handler
    "do" @indent @extend .)
  (interface_type
    "interface" @indent @extend .)
  (interface_type
    (ancestors) @indent @extend .)
  (for_statement
    "do" @indent @extend .)
  (if_statement
    "else" @indent @extend .)
  (if_statement
    "if" @anchor
    "then" @indent @extend .)
  (while_statement
    "do" @indent @extend .)
  (with_statement
    "do" @indent @extend .)
  (case_arm
    ":" @indent @extend .)
]

(_
  [
    "const"
    "finalization"
    "initialization"
    "type"
    "var"
  ] @extend .)

; property A: B
;   read C
((property_declaration) @indent @extend
  (#not-match? @indent ";\\s*$"))

(ERROR
  "property" @opener
  .
  (identifier)
  .
  ":"
  .
  (_) .) @indent @extend

; What comes after a line of a section is still in it
[
  (const_section)
  (finalization_section)
  (initialization_section)
  (type_section)
  (var_section)
] @extend

(ERROR
  "if" @anchor
  "then" @indent @extend .)

[
  (asm_body)
  (comment)
  (string)
] @opaque
