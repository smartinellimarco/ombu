; inherits: hlsl
; From nvim-treesitter (Apache-2.0).

; Names

(function_declaration
  name: (identifier) @function)

(hinted_declarator
  name: (identifier) @variable)

(field_declaration
  (hinted_declarator
    name: (identifier) @variable.other.member))

(property_declaration
  name: (identifier) @variable.other.member)

(accessor_parameter
  (identifier) @variable.parameter)

(module_name
  (identifier) @namespace)

(import_declaration
  name: (string_literal) @string.special.path)

(module_declaration
  name: (string_literal) @string.special.path)

(intrinsic_statement
  (string_literal) @string.special)

; Types

(generic_parameter
  name: (type_identifier) @type.parameter)

(generic_parameter
  name: (identifier) @constant)

[
  (extension_specifier
    parameters: (template_argument_list
      (type_descriptor
        type: (type_identifier) @type.parameter)))
  (function_declaration
    type_parameters: (template_argument_list
      (type_descriptor
        type: (type_identifier) @type.parameter)))
  (function_declarator
    declarator: (template_function
      arguments: (template_argument_list
        (type_descriptor
          type: (type_identifier) @type.parameter))))
  (struct_specifier
    name: (template_type
      arguments: (template_argument_list
        (type_descriptor
          type: (type_identifier) @type.parameter))))
]

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Array" "Conditional" "DifferentialPair" "Optional" "ParameterBlock" "Ptr" "String" "This"
    "Tuple"))

((identifier) @type.builtin
  (#eq? @type.builtin "This"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "none" "nullptr"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "abort"
    "abs" "acos" "acosh" "all" "AllMemoryBarrier" "AllMemoryBarrierWithGroupSync" "any" "Append" "asdouble"
    "asfloat" "asin" "asinh" "asint" "asuint" "atan" "atanh" "CalculateLevelOfDetail"
    "CalculateLevelOfDetailUnclamped" "ceil" "clamp" "clip" "Consume" "cos" "cosh" "countbits" "cross"
    "D3DCOLORtoUBYTE4" "ddx" "ddx_coarse" "ddx_fine" "ddy" "ddy_coarse" "ddy_fine" "DecrementCounter"
    "degrees" "determinant" "DeviceMemoryBarrier" "DeviceMemoryBarrierWithGroupSync" "DispatchMesh"
    "distance" "dot" "dot2add" "dot4add_i8packed" "dot4add_u8packed" "dst" "errorf"
    "EvaluateAttributeAtCentroid" "EvaluateAttributeAtSample" "EvaluateAttributeSnapped" "exp" "exp2"
    "f16tof32" "f32tof16" "faceforward" "firstbithigh" "firstbitlow" "floor" "fma" "fmod" "frac" "frexp"
    "fwidth" "Gather" "GatherAlpha" "GatherBlue" "GatherCmp" "GatherCmpAlpha" "GatherCmpBlue"
    "GatherCmpGreen" "GatherCmpRed" "GatherGreen" "GatherRaw" "GatherRed" "GetDimensions"
    "GetRenderTargetSampleCount" "GetRenderTargetSamplePosition" "GetSamplePosition" "GroupMemoryBarrier"
    "GroupMemoryBarrierWithGroupSync" "IncrementCounter" "InterlockedAdd" "InterlockedAnd"
    "InterlockedCompareExchange" "InterlockedCompareExchangeFloatBitwise" "InterlockedCompareStore"
    "InterlockedCompareStoreFloatBitwise" "InterlockedExchange" "InterlockedMax" "InterlockedMin"
    "InterlockedOr" "InterlockedXor" "isfinite" "IsHelperLane" "isinf" "isnan" "ldexp" "length" "lerp"
    "lit" "Load" "Load2" "Load3" "Load4" "log" "log10" "log2" "mad" "max" "min" "modf" "msad4" "mul"
    "noise" "NonUniformResourceIndex" "normalize" "pow" "printf" "Process2DQuadTessFactorsAvg"
    "Process2DQuadTessFactorsMax" "Process2DQuadTessFactorsMin" "ProcessIsolineTessFactors"
    "ProcessQuadTessFactorsAvg" "ProcessQuadTessFactorsMax" "ProcessQuadTessFactorsMin"
    "ProcessTriTessFactorsAvg" "ProcessTriTessFactorsMax" "ProcessTriTessFactorsMin" "QuadAll" "QuadAny"
    "QuadReadAcrossDiagonal" "QuadReadAcrossX" "QuadReadAcrossY" "QuadReadLaneAt" "radiants" "rcp"
    "reflect" "refract" "RestartStrip" "reversebits" "round" "rsqrt" "Sample" "SampleBias" "SampleCmp"
    "SampleCmpBias" "SampleCmpGrad" "SampleCmpLevel" "SampleCmpLevelZero" "SampleGrad" "SampleLevel"
    "saturate" "SetMeshOutputCounts" "sign" "sin" "sincos" "sinh" "smoothstep" "sqrt" "step" "Store"
    "Store2" "Store3" "Store4" "tan" "tanh" "tex1D" "tex1Dbias" "tex1Dgrad" "tex1Dlod" "tex1Dproj" "tex2D"
    "tex2Dbias" "tex2Dgrad" "tex2Dlod" "tex2Dproj" "tex3D" "tex3Dbias" "tex3Dgrad" "tex3Dlod" "tex3Dproj"
    "texCUBE" "texCUBEbias" "texCUBEgrad" "texCUBElod" "texCUBEproj" "transpose" "trunc"
    "WaveActiveAllEqual" "WaveActiveAllEqualBool" "WaveActiveAllTrue" "WaveActiveAnyTrue"
    "WaveActiveBallot" "WaveActiveBitAnd" "WaveActiveBitOr" "WaveActiveBitXor" "WaveActiveCountBits"
    "WaveActiveMax" "WaveActiveMin" "WaveActiveProduct" "WaveActiveSum" "WaveGetLaneCount"
    "WaveGetLaneIndex" "WaveIsFirstLane" "WaveMatch" "WaveMultiPrefixAnd" "WaveMultiPrefixCountBits"
    "WaveMultiPrefixOr" "WaveMultiPrefixProduct" "WaveMultiPrefixSum" "WaveMultiPrefixXor"
    "WavePrefixCountBits" "WavePrefixProduct" "WavePrefixSum" "WaveReadLaneAt" "WaveReadLaneFirst"
    "WriteSamplerFeedback" "WriteSamplerFeedbackBias" "WriteSamplerFeedbackGrad"
    "WriteSamplerFeedbackLevel"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "bwd_diff" "detach" "diffPair" "fwd_diff" "makeTuple" "updateDiff" "updatePair"
    "updatePrimal"))

; Keywords

[
  "__exported"
  "__include"
  "implementing"
  "import"
  "module"
] @keyword.control.import

[
  "__deinit"
  "__init"
  "__subscript"
  "func"
  "functype"
  "get"
  "ref"
  "set"
] @keyword.function

[
  "__constraint"
  "__extension"
  "__generic"
  "associatedtype"
  "extension"
  "interface"
  "let"
  "property"
  "type_param"
  "typealias"
  "var"
  "where"
] @keyword.storage.type

[
  "__constref"
  "__postfix"
  "__prefix"
  "__ref"
  "dyn"
  "implicit"
  "internal"
  "layout"
  "no_diff"
  "optional"
  "override"
  "private"
  "public"
  "some"
] @keyword.storage.modifier

(builtin_modifier
  _ @attribute
  (argument_list))

(layout_specification
  (layout_qualifiers
    (qualifier
      .
      (identifier) @attribute)))

"attribute_syntax" @keyword.storage.type

(attribute_syntax
  name: (identifier) @attribute)

[
  "as"
  "each"
  "expand"
  "is"
] @keyword.operator

[
  "throws"
  "try"
] @keyword.control.exception

[
  "__stage_switch"
  "__target_switch"
] @keyword.control.conditional

"defer" @keyword.control

(for_in_statement
  "in" @keyword.control.repeat)

(do_catch_statement
  "do" @keyword.control.exception)

[
  "__intrinsic_asm"
  "spirv_asm"
] @keyword

; Signs

"=>" @operator

(type_constraint
  "==" @operator)

(_
  requirement: _
  "&" @operator)
