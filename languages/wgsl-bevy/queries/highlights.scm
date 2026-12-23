; inherits: wgsl
; From nvim-treesitter (Apache-2.0).

[
  "override"
  "virtual"
] @keyword.storage.modifier

; Imports: `#import bevy_pbr::mesh_view_bindings view`

[
  "#define_import_path"
  "#import"
  "as"
] @keyword.control.import

(import_path
  (identifier) @namespace)

(function_declaration
  name: (import_path
    (identifier) @function .))

"::" @punctuation.delimiter

; Conditions

[
  "#else"
  "#endif"
  "#ifdef"
  "#ifndef"
] @keyword.directive

(preproc_ifdef
  name: (identifier) @constant)

(preproc_ifdef
  (struct_member
    (variable_identifier_declaration
      name: (identifier) @variable.other.member)))

(preproc_else
  (struct_member
    (variable_identifier_declaration
      name: (identifier) @variable.other.member)))
