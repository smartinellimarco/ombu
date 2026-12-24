; inherits: _c,_cpp
; From nvim-treesitter (Apache-2.0).

[
  "in"
  "inout"
  "out"
  (qualifiers)
] @keyword.storage.modifier

"cbuffer" @keyword.storage.type

(cbuffer_specifier
  name: (type_identifier) @type)

"discard" @keyword.control.return

((type_identifier) @type.builtin
  (#match? @type.builtin
    "^((bool|int|uint|dword|half|float|double|min16float|min10float|min16int|min12int|min16uint)([1-4](x[1-4])?)?|(RW|RasterizerOrdered)?(Structured|ByteAddress)?Buffer|(Append|Consume)StructuredBuffer|(RW|RasterizerOrdered|Feedback)?Texture[123](D|DMS|DMSArray|DArray)|TextureCube(Array)?|sampler([123]D|CUBE)?|Sampler(Comparison)?State|ConstantBuffer|(Point|Line|Triangle)Stream|(Input|Output)Patch|RaytracingAccelerationStructure|RayDesc|RayQuery|vector|matrix|string)$"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "abs" "acos" "all" "any" "asfloat" "asin" "asint" "asuint" "atan" "atan2" "ceil" "clamp" "clip" "cos" "cosh"
    "countbits" "cross" "ddx" "ddx_coarse" "ddx_fine" "ddy" "ddy_coarse" "ddy_fine" "degrees" "determinant"
    "distance" "dot" "exp" "exp2" "f16tof32" "f32tof16" "faceforward" "firstbithigh" "firstbitlow" "floor" "fma"
    "fmod" "frac" "frexp" "fwidth" "isfinite" "isinf" "isnan" "ldexp" "length" "lerp" "lit" "log" "log10" "log2"
    "mad" "max" "min" "modf" "mul" "noise" "normalize" "pow" "radians" "rcp" "reflect" "refract" "reversebits"
    "round" "rsqrt" "saturate" "sign" "sin" "sincos" "sinh" "smoothstep" "sqrt" "step" "tan" "tanh" "tex1D" "tex2D"
    "tex2Dbias" "tex2Dgrad" "tex2Dlod" "tex2Dproj" "tex3D" "texCUBE" "transpose" "trunc"
    "AllMemoryBarrier" "AllMemoryBarrierWithGroupSync" "DeviceMemoryBarrier" "DeviceMemoryBarrierWithGroupSync"
    "GroupMemoryBarrier" "GroupMemoryBarrierWithGroupSync" "InterlockedAdd" "InterlockedAnd"
    "InterlockedCompareExchange" "InterlockedCompareStore" "InterlockedExchange" "InterlockedMax"
    "InterlockedMin" "InterlockedOr" "InterlockedXor"))

((call_expression
  function: (identifier) @type.builtin)
  (#match? @type.builtin
    "^(bool|int|uint|dword|half|float|double|min16float|min10float|min16int|min12int|min16uint)[1-4](x[1-4])?$"))

; `float4 position : SV_Position`

(semantics
  (identifier) @attribute)

(semantics
  (argument_list
    (identifier) @constant))

; In a struct the grammar takes it for the width of a field

(bitfield_clause
  (identifier) @attribute)

(bitfield_clause
  (call_expression
    function: (identifier) @attribute
    arguments: (argument_list
      (identifier)* @constant)))

(hlsl_attribute) @attribute

(hlsl_attribute
  (identifier) @attribute)

(hlsl_attribute
  (call_expression
    function: (identifier) @attribute))

; Buffers, and the effects of Direct3D 9

[
  "CBUFFER_END"
  "CBUFFER_START"
  "GLOBAL_CBUFFER_START"
  "pass"
  "Pass"
  "tbuffer"
  "technique"
  "Technique"
  "technique10"
  "technique11"
] @keyword.storage.type

[
  "compile"
  "sampler_state"
] @keyword.operator

(technique_definition
  name: (identifier) @type)

(pass_definition
  name: (identifier) @type)

(state_assignment
  name: (identifier) @variable.other.member)

(effect_annotation
  name: (identifier) @variable.other.member)

(effect_annotations
  (identifier) @constant)

(effect_annotations
  [
    "<"
    ">"
  ] @punctuation.bracket)

(state_call
  function: (identifier) @function.builtin)

(compile_expression
  profile: (identifier) @constant.builtin
  function: (identifier) @function)
