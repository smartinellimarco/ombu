; inherits: c
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(this) @variable.builtin

((identifier) @variable.other.member
  (#match? @variable.other.member "^m_"))

; Names of spaces

(namespace_identifier) @namespace

((namespace_identifier) @type
  (#match? @type "^[A-Z]"))

(using_declaration
  "namespace"
  [
    (identifier) @namespace
    (qualified_identifier
      name: (identifier) @namespace)
  ])

(namespace_alias_definition
  (nested_namespace_specifier
    (namespace_identifier) @namespace))

; Types

(concept_definition
  name: (identifier) @type)

(type_parameter_declaration
  (type_identifier) @type.parameter)

(optional_type_parameter_declaration
  name: (type_identifier) @type.parameter)

(variadic_type_parameter_declaration
  (type_identifier) @type.parameter)

(template_template_parameter_declaration
  (type_parameter_declaration
    (type_identifier) @type.parameter))

((qualified_identifier
  name: (identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z]"))

; Parameters

(parameter_declaration
  declarator: (reference_declarator
    (identifier) @variable.parameter))

(optional_parameter_declaration
  declarator: (identifier) @variable.parameter)

(optional_parameter_declaration
  declarator: (_
    [
      declarator: (identifier) @variable.parameter
      (identifier) @variable.parameter
    ]))

(variadic_parameter_declaration
  declarator: (variadic_declarator
    (identifier) @variable.parameter))

(variadic_parameter_declaration
  declarator: (reference_declarator
    (variadic_declarator
      (identifier) @variable.parameter)))

; Functions

(call_expression
  function: (qualified_identifier
    name: (identifier) @function))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (identifier) @function)))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (qualified_identifier
        name: (identifier) @function))))

(call_expression
  function: (template_function
    name: (identifier) @function))

(call_expression
  function: (qualified_identifier
    name: (template_function
      name: (identifier) @function)))

(call_expression
  function: (qualified_identifier
    name: (qualified_identifier
      name: (template_function
        name: (identifier) @function))))

(template_method
  name: (field_identifier) @function.method)

(function_declarator
  declarator: (field_identifier) @function.method)

(function_declarator
  declarator: (qualified_identifier
    name: (identifier) @function))

(function_declarator
  declarator: (qualified_identifier
    name: (qualified_identifier
      name: (identifier) @function)))

(function_declarator
  declarator: (qualified_identifier
    name: (qualified_identifier
      name: (qualified_identifier
        name: (identifier) @function))))

(function_declarator
  declarator: (template_function
    name: (identifier) @function))

(operator_name) @function

(operator_name
  "operator" @keyword)

(operator_cast
  "operator" @keyword)

; What makes and what destroys

((class_specifier
  name: (type_identifier) @_class
  body: (field_declaration_list
    [
      (function_definition
        declarator: (function_declarator
          declarator: (identifier) @constructor))
      (declaration
        declarator: (function_declarator
          declarator: (identifier) @constructor))
    ]))
  (#eq? @_class @constructor))

((struct_specifier
  name: (type_identifier) @_class
  body: (field_declaration_list
    [
      (function_definition
        declarator: (function_declarator
          declarator: (identifier) @constructor))
      (declaration
        declarator: (function_declarator
          declarator: (identifier) @constructor))
    ]))
  (#eq? @_class @constructor))

((function_declarator
  declarator: (qualified_identifier
    scope: (namespace_identifier) @_class
    name: (identifier) @constructor))
  (#eq? @_class @constructor))

(destructor_name
  "~" @operator
  (identifier) @constructor)

(new_expression
  type: (type_identifier) @constructor)

(field_initializer
  (field_identifier) @variable.other.member)

(using_declaration
  (qualified_identifier
    name: (identifier) @type)
  (#match? @type "^[A-Z]"))

; Literals

(raw_string_literal) @string

(raw_string_delimiter) @label

(user_defined_literal
  (literal_suffix) @type)

; Keywords

[
  "asm"
  "concept"
  "requires"
  "static_assert"
  "using"
] @keyword

[
  "alignof"
  "decltype"
  "delete"
  "new"
] @keyword.operator

((template_function
  name: (identifier) @keyword.operator)
  (#any-of? @keyword.operator "const_cast" "dynamic_cast" "reinterpret_cast" "static_cast"))

[
  "and"
  "and_eq"
  "bitand"
  "bitor"
  "compl"
  "not"
  "not_eq"
  "or"
  "or_eq"
  "xor"
  "xor_eq"
] @keyword.operator

[
  "class"
  "namespace"
  "template"
  "typename"
] @keyword.storage.type

[
  "consteval"
  "constexpr"
  "constinit"
  "explicit"
  "friend"
  "inline"
  "mutable"
  "virtual"
  (access_specifier)
  (lambda_specifier)
  (virtual_specifier)
] @keyword.storage.modifier

(default_method_clause
  "default" @keyword.storage.modifier)

(delete_method_clause
  "delete" @keyword.storage.modifier)

(pure_virtual_clause) @constant.builtin

[
  "catch"
  "noexcept"
  "throw"
  "try"
] @keyword.control.exception

"co_await" @keyword.control

[
  "co_return"
  "co_yield"
] @keyword.control.return

[
  "import"
  "export"
  "module"
] @keyword.control.import

; Signs

[
  "\"\""
  "->*"
  ".*"
  "<=>"
  "[]"
  "()"
] @operator

(template_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(template_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

; What Slang adds: interfaces, extensions, properties and what a shader says of its data
[
  "__exported"
  "import"
] @keyword.control.import

(import_statement
  (identifier) @namespace)

(module_name
  (identifier) @namespace)

"__init" @constructor

[
  "__subscript"
  "get"
  "set"
] @keyword.function

[
  "associatedtype"
  "cbuffer"
  "extension"
  "interface"
  "property"
  "let"
  "var"
  "where"
] @keyword.storage.type

"module" @keyword.storage.type

[
  (qualifiers)
  "centroid"
  "column_major"
  "dyn"
  "globallycoherent"
  "groupshared"
  "in"
  "inout"
  "linear"
  "nointerpolation"
  "noperspective"
  "out"
  "row_major"
  "sample"
  "shared"
  "snorm"
  "some"
  "uniform"
  "unorm"
  "point"
  "line"
  "triangle"
  "lineadj"
  "triangleadj"
] @keyword.storage.modifier

(discard_statement) @keyword.control.return

[
  "as"
  "is"
] @keyword.operator

"This" @type.builtin

[
  (interface_requirements
    (identifier) @type)
  (binary_expression
    [
      "as"
      "is"
    ]
    right: (identifier) @type)
]

(property_declaration
  (identifier) @variable.other.member)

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
  function: (identifier) @type.builtin)
  (#match? @type.builtin "^(bool|double|float|half|int|uint)([1-4](x[1-4])?)?$"))

((type_identifier) @type.builtin
  (#match? @type.builtin "^(bool|double|float|half|int|uint)([1-4](x[1-4])?)?$"))

; [shader("vertex")], and : SV_Position
(semantics
  ":" @punctuation.delimiter)

; The braces of a property are read apart
((compound_statement) @punctuation.bracket
  (#any-of? @punctuation.bracket "{" "}"))

(hlsl_attribute
  [
    "["
    "]"
  ] @attribute)

(hlsl_attribute
  [
    (identifier) @attribute
    (call_expression
      function: (identifier) @attribute)
  ])

(semantics
  (identifier) @attribute)

((identifier) @variable.builtin
  (#match? @variable.builtin "^SV_"))
