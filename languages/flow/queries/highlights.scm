; inherits: typescript,_jsx

; Types

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "$ArrayBufferView" "$ArrayLike" "$AsyncIterable" "$AsyncIterator" "$Call" "$Diff" "$ElementType"
    "$Exact" "$ExactValues" "$Exports" "$FlowFixMe" "$Iterable" "$Iterator" "$KeyMirror" "$Keys"
    "$NonMaybeType" "$ObjMap" "$ObjMapConst" "$ObjMapi" "$Partial" "$PropertyType" "$ReadOnly"
    "$ReadOnlyArray" "$ReadOnlyMap" "$ReadOnlySet" "$Rest" "$Shape" "$Subtype" "$Supertype" "$TupleMap"
    "$Values" "AsyncGenerator" "AsyncIterable" "AsyncIterator" "Class" "Generator" "Iterable" "Iterator"
    "Keys" "ReadonlyArray" "ReadonlyMap" "ReadonlySet" "StringPrefix" "StringSuffix" "Values" "bigint"
    "empty" "mixed")
  (#is-not? local))

(existential_type) @type.builtin

[
  "{|"
  "|}"
] @punctuation.bracket

; Who can write a property and who can only read it
(_
  variance: _ @keyword.storage.modifier)

(index_signature
  sign: _ @punctuation.special)

(lookup_type
  "?." @punctuation.delimiter)

(internal_slot
  (identifier) @function.builtin)

; Names

(component_declaration
  name: (identifier) @function)

(hook_declaration
  name: (identifier) @function)

(record_expression
  constructor: (identifier) @constructor)

(record_expression
  constructor: (member_expression
    property: (property_identifier) @constructor))

(instance_pattern
  constructor: (identifier) @constructor)

(instance_pattern
  constructor: (member_expression
    property: (property_identifier) @constructor))

; `a as b`: the first is what it is called by
(required_parameter
  name: (identifier) @variable.other.member
  "as")

(optional_parameter
  name: (identifier) @variable.other.member
  "as")

(required_parameter
  "as"
  pattern: (identifier) @variable.parameter)

(optional_parameter
  "as"
  pattern: (identifier) @variable.parameter)

(required_parameter
  name: (identifier) @variable.parameter
  !pattern)

(optional_parameter
  name: (identifier) @variable.parameter
  !pattern)

; Keywords

[
  "component"
  "hook"
] @keyword.function

"record" @keyword.storage.type

[
  "opaque"
  "proto"
  "writeonly"
] @keyword.storage.modifier

[
  "implies"
  "renders"
  "renders?"
  "renders*"
] @keyword.operator

[
  "mixins"
  "super"
  "%checks"
] @keyword

"match" @keyword.control.conditional

(as_pattern
  "as" @keyword.operator)

(required_parameter
  "as" @keyword.operator)

(optional_parameter
  "as" @keyword.operator)
