; What has no `;` yet goes on below, in the languages whose statements end with one:
;
; $a = $b
;     ->c()
;     ->d();
((ERROR
  _ @_before
  .
  (_) @indent @extend .)
  (#match? @_before "[;{}]$|^(//|/[*])|\\bend\\w*$")
  (#next-to? @_before @indent)
  (#not-match? @extend "([,:;(<{}\\[]|\\bend\\w*)\\s*$|^([\\[<@#]|//|/[*]|(const|final|late|var)$|\\s*$)|<\\n[^>]*$")
  (#not-kind-eq? @_before "from_clause")
  (#not-kind-eq? @extend
    "for_statement" "foreach_statement" "if_statement" "initialized_variable_definition" "or_pattern" "visibility"
    "while_statement" "yul_assignment" "yul_function_call" "yul_variable_declaration"))

((ERROR
  .
  (_) @indent @extend .)
  (#first-on-line? @indent)
  (#not-match? @extend "([,:;(<{}\\[]|\\bend\\w*)\\s*$|^([\\[<@#]|//|/[*]|\\s*$)|<\\n[^>]*$"))

; Its last piece is after a word, a sign or a type
((ERROR
  _ @_before
  .
  (_) @indent @extend .)
  (#match? @_before "^(await|echo|in|match|print|return|throw|yield)$")
  (#next-to? @_before @indent)
  (#same-line? @_before @indent)
  (#not-match? @extend "([,:;(<{}\\[]|\\bend\\w*)\\s*$|^\\s*$"))

; if (a)
;     b
((ERROR
  _ @anchor
  .
  (_
    _ @indent @extend .) .)
  (#eq? @indent ")")
  (#match? @anchor "^(else_?if|for|foreach|if|switch|while)$"))

((ERROR
  _ @_before
  .
  (_) @indent @extend .)
  (#match? @_before "^([-+*/%&|^<>=!?.]+|and|or)$")
  (#not-any-of? @_before "->" "=>")
  (#not-first-on-line? @_before)
  (#next-to? @_before @indent)
  (#same-line? @_before @indent)
  (#not-match? @extend "([,:;(<{}\\[]|\\bend\\w*)\\s*$|^\\s*$"))

((ERROR
  (_) @_type
  .
  (_) @indent @extend .)
  (#first-on-line? @_type)
  (#next-to? @_type @indent)
  (#same-line? @_type @indent)
  (#not-match? @_type "[:;{}\\]]\\s*$|^([\\[<@#]|//|/[*]|(const|final|late)$)")
  (#not-match? @extend "([,:;(<{}\\[]|\\bend\\w*)\\s*$|^([(\\[<@#]|//|/[*]|\\s*$)"))

((ERROR
  _ @opener .) @indent @extend
  (#match? @opener "^(await|echo|print|return|throw|yield)$"))

; So does what ends in an operator, and an operand that starts its line has the next one under it
((ERROR
  (_) @_left
  .
  _ @indent @extend)
  (#match? @indent "^([-+*/%&|^<>=!?~.]+|and|as|eq|in|instanceof|is|ne|or|orelse|x|xor)$")
  (#not-any-of? @indent "->" "=>")
  (#one-line? @_left)
  (#not-first-on-line? @_left))

((ERROR
  (_) @_left
  .
  _ @extend)
  (#match? @extend "^([-+*/%&|^<>=!?~.]+|and|as|eq|in|instanceof|is|ne|or|orelse|x|xor)$")
  (#not-any-of? @extend "->" "=>")
  (#not-one-line? @_left))

((ERROR
  (_) @_left
  .
  _ @indent @extend)
  (#match? @indent "^[-+*/%&|^<>?~]*=$")
  (#not-any-of? @indent "<=" ">=")
  (#next-to? @_left @indent))

; The parser can make up the `;`
((_
  (MISSING ";") .) @indent @extend
  (#kind-eq? @indent
    "assert_statement" "assignment_statement" "auto_declaration" "const_item" "constant_declaration" "delete_statement"
    "echo_statement" "emit_statement" "expression_statement" "field_declaration" "global_variable_decl"
    "let_declaration" "let_statement" "local_declaration" "local_declaration_statement" "local_variable_declaration"
    "property_declaration" "return_statement" "revert_statement" "state_variable_declaration" "statement_expression"
    "static_item" "throw_statement" "type_item" "uniform_declaration" "var_statement" "variable_declaration"
    "variable_declaration_statement" "yield_statement")
  (#not-match? @extend "[{}]\\s*$|^\\s*$"))
