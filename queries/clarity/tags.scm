; From Helix (MPL-2.0).

; Functions
(private_function
  (function_signature
    (identifier) @name)) @definition.function

(read_only_function
  (function_signature
    (identifier) @name)) @definition.function

(public_function
  (function_signature
    (identifier) @name)) @definition.function

; Traits
(trait_definition
  "define-trait" . (identifier) @name) @definition.interface

; Constants
(constant_definition
  "define-constant" . (identifier) @name) @definition.constant

; Data variables
(variable_definition
  "define-data-var" . (identifier) @name) @definition.constant

; Maps
(mapping_definition
  "define-map" . (identifier) @name) @definition.struct

; Tokens
(fungible_token_definition
  "define-fungible-token" . (identifier) @name) @definition.type

(non_fungible_token_definition
  "define-non-fungible-token" . (identifier) @name) @definition.type
