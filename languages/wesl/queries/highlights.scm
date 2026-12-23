; From Helix (MPL-2.0).

(identifier) @variable

; Types
(type_specifier
  (identifier) @type)

((type_specifier
  (identifier) @type.builtin)
  (#match? @type.builtin "^(array|atomic|bool|f16|f32|i32|ptr|u32|(vec|mat)[234].*|(texture|sampler)(_.+)?)$"))

(template_list
  (identifier) @type)

((template_list
  (identifier) @type.builtin)
  (#match? @type.builtin "^(bool|f16|f32|i32|u32|(vec|mat)[234].*)$"))

((template_list
  (identifier) @constant)
  (#match? @constant "^(r|bgra|rg)[0-9]+[a-z]*(float|sint|uint|unorm|snorm)$"))

(struct_decl
  name: (identifier) @type)

(type_alias_decl
  name: (identifier) @type)

; Members and parameters
(struct_member
  name: (identifier) @variable.other.member)

(named_component_expression
  component: (_) @variable.other.member)

(param
  name: (identifier) @variable.parameter)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(global_value_decl
  name: (identifier) @constant)

(attribute
  "@" @attribute)

(attribute
  name: (identifier) @attribute)

((attribute
  name: (identifier) @_name
  (argument_list
    (identifier) @constant.builtin))
  (#any-of? @_name "builtin" "interpolate"))

; @if(a) … @else …
((attribute
  name: (identifier) @keyword.directive)
  (#any-of? @keyword.directive "elif" "else" "if"))

; Functions
(function_header
  name: (identifier) @function)

(call_expression
  (identifier) @function)

(func_call_statement
  (identifier) @function)

((call_expression
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((call_expression
  (identifier) @type.builtin)
  (#match? @type.builtin "^(array|bool|f16|f32|i32|u32|(vec|mat)[234].*)$"))

((call_expression
  (identifier) @function.builtin)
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

((func_call_statement
  (identifier) @function.builtin)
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

; Modules
(ident_path
  (identifier) @namespace)

(import_path
  (identifier) @namespace)

((import_path
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin "package" "super"))

((ident_path
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin "package" "super"))

(import_item
  name: (identifier) @namespace)

(import_item
  rename: (identifier) @namespace)

((import_item
  (identifier) @type)
  (#match? @type "^[A-Z]"))

((import_item
  (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Literals
(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(bool_literal) @constant.builtin.boolean

(string_literal) @string

(preproc_bevy_import
  (string_literal) @string.special.path)

(preproc_value) @constant.macro

; Keywords
[
  "alias"
  "const"
  "let"
  "override"
  "struct"
  "var"
] @keyword.storage.type

(function_header
  "override" @keyword.storage.modifier)

(visibility) @keyword.storage.modifier

"virtual" @keyword.storage.modifier

(variable_decl
  (template_list
    (identifier) @keyword.storage.modifier))

"fn" @keyword.function

[
  "break"
  "continue"
  "continuing"
  "for"
  "loop"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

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

[
  "#import"
  "as"
  "import"
] @keyword.control.import

[
  "const_assert"
  "diagnostic"
  "enable"
  "requires"
  (preproc_directive)
] @keyword.directive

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
  "="
  "=="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
  (greater_than)
  (greater_than_equal)
  (less_than)
  (less_than_equal)
  (shift_left)
  (shift_left_assign)
  (shift_right)
  (shift_right_assign)
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (template_args_end)
  (template_args_start)
] @punctuation.bracket

(line_comment) @comment.line

(block_comment) @comment.block

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))

(assignment_statement
  left: "_" @variable.builtin)

; #define_import_path game::water
((preproc_custom
  directive: (preproc_directive) @keyword.control.import)
  (#eq? @keyword.control.import "#define_import_path"))

((preproc_custom
  directive: (preproc_directive) @_directive
  (identifier) @namespace)
  (#eq? @_directive "#define_import_path"))
