[
  (case)
  (circuit)
  (class)
  (contract)
  (domain)
  (formal)
  (instance_choice)
  (json)
  (layer)
  (layer_block)
  (match)
  (memory)
  (module)
  (option_declaration)
  (when)
] @indent

[
  (case)
  (circuit)
  (class)
  (contract)
  (domain)
  (formal)
  (instance_choice)
  (layer)
  (layer_block)
  (match)
  (memory)
  (module)
  (option_declaration)
  (when)
] @extend

; reg r : UInt<8>, clock with :
;   reset => (reset, UInt<8>(0))
(register
  "with") @indent

(else_clause
  "else" @outdent)

"]" @outdent

; What is left open
(ERROR
  ":" @indent @extend)
