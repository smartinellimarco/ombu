[
  (alternative)
  (nonterminal)
  (source_file)
] @local.scope

(macro_parameters
  (identifier) @local.definition.type.parameter)

; What the lexer gives, as `"+" => PLUS` and `NUM => Token::Num(<i32>)`
(terminal) @local.definition.constant

[
  (symbol_name)
  (type_identifier)
] @local.reference
