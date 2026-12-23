; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
(type_declaration) @type

(type_declaration
  [
    "array"
    "bool"
    "f16"
    "f32"
    "i32"
    "u32"
    "vec2"
    "vec3"
    "vec4"
  ] @type.builtin)

(type_declaration
  (identifier) @type)

(texel_format) @constant

(struct_declaration
  name: (identifier) @type)

(type_alias_declaration
  (identifier) @type)

; Members and parameters
(struct_member
  (variable_identifier_declaration
    name: (identifier) @variable.other.member))

(composite_value_decomposition_expression
  accessor: (identifier) @variable.other.member)

(postfix_expression
  "."
  (identifier) @variable.other.member)

(parameter
  (variable_identifier_declaration
    name: (identifier) @variable.parameter))

(global_constant_declaration
  (variable_identifier_declaration
    name: (identifier) @constant))

(attribute
  "@" @attribute)

(attribute
  (identifier) @attribute)

; Functions
(function_declaration
  name: (identifier) @function)

(type_constructor_or_function_call_expression
  (type_declaration
    (identifier) @function))

((type_constructor_or_function_call_expression
  (type_declaration
    (identifier) @constructor))
  (#match? @constructor "^([A-Z]|(vec|mat)[234])"))

((type_constructor_or_function_call_expression
  (type_declaration
    (identifier) @function.builtin))
  (#any-of? @function.builtin "abs"
    "acos" "acosh" "all" "any" "arrayLength" "asin" "asinh" "atan" "atan2" "atanh" "atomicAdd" "atomicLoad"
    "atomicStore" "bitcast" "ceil" "clamp" "cos" "cosh" "countLeadingZeros" "countOneBits"
    "countTrailingZeros" "cross" "degrees" "determinant" "distance" "dot" "dpdx" "dpdxCoarse" "dpdxFine"
    "dpdy" "dpdyCoarse" "dpdyFine" "exp" "exp2" "extractBits" "faceForward" "firstLeadingBit"
    "firstTrailingBit" "floor" "fma" "fract" "frexp" "fwidth" "fwidthCoarse" "fwidthFine"
    "gather_depth_compare" "gather_x_components" "insertBits" "inverseSqrt" "ldexp" "length" "log" "log2"
    "max" "min" "mix" "modf" "normalize" "pack2x16float" "pack2x16snorm" "pack2x16unorm" "pack4x8snorm"
    "pack4x8unorm" "pow" "quantizeToF16" "radians" "reflect" "refract" "reverseBits" "round" "saturate"
    "select" "sign" "sin" "sinh" "smoothstep" "sqrt" "step" "storageBarrier" "tan" "tanh"
    "textureDimensions" "textureGather" "textureGatherCompare" "textureLoad" "textureNumLayers"
    "textureNumLevels" "textureNumSamples" "textureSample" "textureSampleBaseClampToEdge"
    "textureSampleBias" "textureSampleCompare" "textureSampleCompareLevel" "textureSampleGrad"
    "textureSampleLevel" "textureStore" "transpose" "trunc" "unpack2x16float" "unpack2x16snorm"
    "unpack2x16unorm" "unpack4x8snorm" "unpack4x8unorm" "workgroupBarrier" "workgroupUniformLoad"))

; Literals
(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(bool_literal) @constant.builtin.boolean

"_" @variable.builtin

(line_comment) @comment.line

(block_comment) @comment.block

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))

; Keywords
"bitcast" @keyword

[
  "let"
  "override"
  "struct"
  "type"
  "var"
] @keyword.storage.type

[
  (access_mode)
  (address_space)
] @keyword.storage.modifier

"fn" @keyword.function

[
  "break"
  "continue"
  "continuing"
  "for"
  "loop"
  "while"
] @keyword.control.repeat

(break_statement) @keyword.control.repeat

(continue_statement) @keyword.control.repeat

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "return"
  (discard_statement)
] @keyword.control.return

(fallthrough_statement) @keyword.control

"enable" @keyword.directive

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  "/"
  "/="
  "<"
  "<<"
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
  (compound_assignment_operator)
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

(type_declaration
  [
    "<"
    ">"
  ] @punctuation.bracket)

(variable_qualifier
  [
    "<"
    ">"
  ] @punctuation.bracket)
