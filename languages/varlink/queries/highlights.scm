; From Helix (MPL-2.0).

(keyword_interface) @keyword.control.import

(interface_name) @namespace

[
  (keyword_error)
  (keyword_type)
] @keyword.storage.type

(keyword_method) @keyword.function

(method
  name: (_) @function)

[
  (error
    name: (_) @type)
  (typedef
    name: (_) @type)
]

(typeref
  (name) @type)

(enum_member_name) @type.enum.variant

(struct_field_name) @variable.other.member

(method
  input: (struct
    member: (struct_field
      name: (_) @variable.parameter)))

[
  (any)
  (bool)
  (float)
  (int)
  (object)
  (string)
] @type.builtin

[
  (arrow)
  (questionmark)
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line
