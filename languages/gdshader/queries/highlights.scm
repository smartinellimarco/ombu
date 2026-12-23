; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin
    "CURRENT_RENDERER" "E" "PI" "RENDERER_COMPATIBILITY" "RENDERER_FORWARD_PLUS" "RENDERER_MOBILE" "TAU"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "ACTIVE" "ALBEDO" "ALPHA" "ALPHA_ANTIALIASING_EDGE" "ALPHA_HASH_SCALE" "ALPHA_SCISSOR_THRESHOLD"
    "ALPHA_TEXTURE_COORDINATE" "AMOUNT_RATIO" "ANISOTROPY" "ANISOTROPY_FLOW" "AO" "AO_LIGHT_AFFECT"
    "ATTENUATION" "ATTRACTOR_FORCE" "AT_CUBEMAP_PASS" "AT_HALF_RES_PASS" "AT_LIGHT_PASS"
    "AT_QUARTER_RES_PASS" "BACKLIGHT" "BINORMAL" "BONE_INDICES" "BONE_WEIGHTS" "CAMERA_DIRECTION_WORLD"
    "CAMERA_POSITION_WORLD" "CAMERA_VISIBLE_LAYERS" "CANVAS_MATRIX" "CLEARCOAT" "CLEARCOAT_ROUGHNESS"
    "CLIP_SPACE_FAR" "COLLIDED" "COLLISION_DEPTH" "COLLISION_NORMAL" "COLOR" "CUSTOM" "CUSTOM0" "CUSTOM1"
    "CUSTOM2" "CUSTOM3" "DELTA" "DENSITY" "DEPTH" "DIFFUSE_LIGHT" "EMISSION" "EMISSION_TRANSFORM"
    "EMITTER_VELOCITY" "EXPOSURE" "EYEDIR" "EYE_OFFSET" "FOG" "FOG_BLEND" "FRAGCOORD" "FRONT_FACING"
    "HALF_RES_COLOR" "INDEX" "INSTANCE_CUSTOM" "INSTANCE_ID" "INTERPOLATE_TO_END" "INV_PROJECTION_MATRIX"
    "INV_VIEW_MATRIX" "IN_SHADOW_PASS" "IRRADIANCE" "LIFETIME" "LIGHT" "LIGHT0_COLOR" "LIGHT0_DIRECTION"
    "LIGHT0_ENABLED" "LIGHT0_ENERGY" "LIGHT0_SIZE" "LIGHT1_COLOR" "LIGHT1_DIRECTION" "LIGHT1_ENABLED"
    "LIGHT1_ENERGY" "LIGHT1_SIZE" "LIGHT2_COLOR" "LIGHT2_DIRECTION" "LIGHT2_ENABLED" "LIGHT2_ENERGY"
    "LIGHT2_SIZE" "LIGHT3_COLOR" "LIGHT3_DIRECTION" "LIGHT3_ENABLED" "LIGHT3_ENERGY" "LIGHT3_SIZE"
    "LIGHTMAP_UV" "LIGHTMAP_UV2" "LIGHT_COLOR" "LIGHT_DIRECTION" "LIGHT_ENERGY" "LIGHT_IS_DIRECTIONAL"
    "LIGHT_POSITION" "LIGHT_VERTEX" "MAIN_CAM_INV_VIEW_MATRIX" "MASS" "METALLIC" "MODELVIEW_MATRIX"
    "MODELVIEW_NORMAL_MATRIX" "MODEL_MATRIX" "MODEL_NORMAL_MATRIX" "MULTIMESH" "NODE_POSITION_VIEW"
    "NODE_POSITION_WORLD" "NORMAL" "NORMAL_MAP" "NORMAL_MAP_DEPTH" "NORMAL_TEXTURE" "NUMBER"
    "OBJECT_POSITION" "OUTPUT_IS_SRGB" "POINT_COORD" "POINT_SIZE" "POSITION" "PROJECTION_MATRIX"
    "QUARTER_RES_COLOR" "RADIANCE" "RANDOM_SEED" "REGION_RECT" "RESTART" "RESTART_COLOR" "RESTART_CUSTOM"
    "RESTART_POSITION" "RESTART_ROT_SCALE" "RESTART_VELOCITY" "RIM" "RIM_TINT" "ROUGHNESS"
    "SCREEN_MATRIX" "SCREEN_PIXEL_SIZE" "SCREEN_UV" "SDF" "SHADOW_ATTENUATION" "SHADOW_MODULATE"
    "SHADOW_VERTEX" "SIZE" "SKY_COORDS" "SPECULAR" "SPECULAR_AMOUNT" "SPECULAR_LIGHT"
    "SPECULAR_SHININESS" "SPECULAR_SHININESS_TEXTURE" "SSS_STRENGTH" "SSS_TRANSMITTANCE_BOOST"
    "SSS_TRANSMITTANCE_COLOR" "SSS_TRANSMITTANCE_DEPTH" "TANGENT" "TEXTURE" "TEXTURE_PIXEL_SIZE" "TIME"
    "TRANSFORM" "USERDATA1" "USERDATA2" "USERDATA3" "USERDATA4" "USERDATA5" "USERDATA6" "UV" "UV2" "UVW"
    "VELOCITY" "VERTEX" "VERTEX_ID" "VIEW" "VIEWPORT_SIZE" "VIEW_INDEX" "VIEW_MATRIX" "VIEW_MONO_LEFT"
    "VIEW_RIGHT" "WORLD_POSITION" "Z_CLIP_SCALE"))

; Types

(primitive_type) @type.builtin

(type_identifier) @type

(struct_definition
  name: (identifier) @type)

; Members and parameters

(field_definition
  declarator: (identifier) @variable.other.member)

(field_definition
  declarator: (array_declarator
    declarator: (identifier) @variable.other.member))

(field_expression
  field: (identifier) @variable.other.member)

(parameter_declaration
  declarator: (identifier) @variable.parameter)

(parameter_declaration
  declarator: (array_declarator
    declarator: (identifier) @variable.parameter))

(const_declaration
  declarator: (init_declarator
    declarator: (identifier) @constant))

(const_declaration
  declarator: (init_declarator
    declarator: (array_declarator
      declarator: (identifier) @constant)))

(group_uniforms_declarator
  (identifier) @label)

[
  (render_mode)
  (shader_type)
] @constant.builtin

; Functions

(function_definition
  declarator: (identifier) @function)

((function_definition
  declarator: (identifier) @function.special)
  (#any-of? @function.special "collide" "fog" "fragment" "light" "process" "sky" "start" "vertex"))

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abs" "acos" "acosh" "all" "any" "asin" "asinh" "atan" "atanh" "bitCount" "bitfieldExtract"
    "bitfieldInsert" "bitfieldReverse" "ceil" "clamp" "cos" "cosh" "cross" "dFdx" "dFdxCoarse" "dFdxFine"
    "dFdy" "dFdyCoarse" "dFdyFine" "degrees" "determinant" "distance" "dot" "emit_subparticle" "equal"
    "exp" "exp2" "faceforward" "findLSB" "findMSB" "floatBitsToInt" "floatBitsToUint" "floor" "fma"
    "fract" "frexp" "fwidth" "fwidthCoarse" "fwidthFine" "greaterThan" "greaterThanEqual" "imulExtended"
    "intBitsToFloat" "inverse" "inversesqrt" "isinf" "isnan" "ldexp" "length" "lessThan" "lessThanEqual"
    "log" "log2" "matrixCompMult" "max" "min" "mix" "mod" "modf" "normalize" "not" "notEqual"
    "outerProduct" "packHalf2x16" "packSnorm2x16" "packSnorm4x8" "packUnorm2x16" "packUnorm4x8" "pow"
    "radians" "reflect" "refract" "round" "roundEven" "screen_uv_to_sdf" "sdf_to_screen_uv" "sign" "sin"
    "sinh" "smoothstep" "sqrt" "step" "tan" "tanh" "texelFetch" "texture" "textureGather" "textureGrad"
    "textureLod" "textureProj" "textureProjGrad" "textureProjLod" "textureQueryLevels" "textureQueryLod"
    "textureSize" "texture_sdf" "texture_sdf_normal" "transpose" "trunc" "uaddCarry" "uintBitsToFloat"
    "umulExtended" "unpackHalf2x16" "unpackSnorm2x16" "unpackSnorm4x8" "unpackUnorm2x16"
    "unpackUnorm4x8" "usubBorrow"))

(method_expression
  method: (identifier) @function.method)

(type_hint
  (identifier) @attribute)

(type_hint
  (call_expression
    function: (identifier) @attribute))

; Preprocessor

[
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
  "#pragma"
  "#undef"
] @keyword.directive

"#include" @keyword.control.import

(preproc_define
  name: (identifier) @constant)

(preproc_define_func
  "("
  (identifier) @variable.parameter)

(preproc_define_func
  name: (identifier) @function.macro)

(preproc_ifdef
  argument: (identifier) @constant)

(preproc_ifndef
  argument: (identifier) @constant)

(preproc_undef
  argument: (identifier) @constant)

((call_expression
  function: (identifier) @keyword.directive)
  (#eq? @keyword.directive "defined"))

; Literals

(string_literal) @string

(preproc_include
  path: (string_literal) @string.special.path)

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "group_uniforms"
  "render_mode"
  "shader_type"
  "stencil_mode"
] @keyword

[
  "const"
  "struct"
] @keyword.storage.type

[
  "uniform"
  "varying"
  (interpolation_specifier)
  (parameter_qualifier)
  (precision_specifier)
  (scope)
] @keyword.storage.modifier

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

[
  "discard"
  "return"
] @keyword.control.return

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
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "^^"
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
