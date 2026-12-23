; From nvim-treesitter (Apache-2.0).

; Names
(identifier) @variable.other.member

(namespace_identifier) @namespace

(prim_definition
  (identifier) @type)

(attribute_type) @type

((attribute_type) @type.builtin
  (#match? @type.builtin
    "^(asset|bool|dictionary|double|float|half|int|int64|opaque|group|pathExpression|string|timecode|token|uchar|uint|uint64|(double|float|half|int)[234]|matrix[234]d|quat[dfh]|(color|normal|point|vector|texCoord[23]|color[34]|normal3|point3|vector3)[dfh]|frame4d)(\\[\\])?$"))

(attribute_property) @attribute

(metadata_assignment
  (identifier) @attribute)

(layer_offset
  (identifier) @attribute)

; symmetryFunction = mirror
(metadata_assignment
  "="
  (identifier) @constant)

; Words
[
  (prim_type)
  (relationship_type)
  "variantSet"
] @keyword.storage.type

[
  (custom)
  (uniform)
  (varying)
] @keyword.storage.modifier

[
  (orderer)
  "append"
  "at"
  "edit"
  "erase"
  "fill"
  "insert"
  "loop"
  "maxsize"
  "minsize"
  "post"
  "pre"
  "prepend"
  "resize"
  "to"
  "write"
] @keyword

[
  (None)
  (animation_block)
  (display_unit)
  (permission)
  (spline_curve_type)
  (spline_tangent_algorithm)
  "curve"
  "held"
  "linear"
  "none"
  "oscillate"
  "repeat"
  "reset"
  "sloped"
] @constant.builtin

; Values
(bool) @constant.builtin.boolean

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(string) @string

; The name of a prim, and of a variant
(prim_definition
  (string) @label)

(variant
  (string) @label)

(variant_set_definition
  (string) @label)

(escape_sequence) @constant.character.escape

(asset_path) @string.special.path

(prim_path) @string.special.symbol

; Signs
[
  "&"
  "="
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

; The version of the format
((comment) @keyword.directive
  (#match? @keyword.directive "^#usda "))

; A text on its own says what it is of
(metadata
  (string) @comment.block.documentation)
