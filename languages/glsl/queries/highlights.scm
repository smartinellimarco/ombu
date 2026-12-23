; inherits: c
; From Helix (MPL-2.0).

; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  "attribute"
  "buffer"
  "centroid"
  "coherent"
  "flat"
  "highp"
  "in"
  "inout"
  "invariant"
  "layout"
  "lowp"
  "mediump"
  "noperspective"
  "out"
  "patch"
  "precise"
  "precision"
  "readonly"
  "sample"
  "shared"
  "smooth"
  "uniform"
  "varying"
  "writeonly"
] @keyword.storage.modifier

"subroutine" @keyword.function

(extension_behavior) @keyword.directive

((expression_statement
  (identifier) @keyword.control.return)
  (#eq? @keyword.control.return "discard"))

(extension_storage_class) @attribute

((type_identifier) @type.builtin
  (#match? @type.builtin "^([biud]?vec[234]|d?mat[234](x[234])?|[iu]?(sampler|image|texture|subpassInput)[0-9A-Za-z]*|atomic_uint)$"
))

((call_expression
  function: (identifier) @type.builtin)
  (#match? @type.builtin "^([biud]?vec[234]|d?mat[234](x[234])?)$"))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "acos" "acosh" "all" "any" "asin" "asinh" "atan" "atanh" "barrier" "bitCount" "bitfieldExtract"
    "bitfieldInsert" "bitfieldReverse" "ceil" "clamp" "cos" "cosh" "cross" "dFdx" "dFdy" "degrees"
    "determinant" "distance" "dot" "equal" "exp" "exp2" "faceforward" "findLSB" "findMSB" "floatBitsToInt"
    "floatBitsToUint" "floor" "fma" "fract" "frexp" "fwidth" "greaterThan" "greaterThanEqual"
    "groupMemoryBarrier" "imageAtomicAdd" "imageLoad" "imageSize" "imageStore" "intBitsToFloat"
    "interpolateAtCentroid" "inverse" "inversesqrt" "isinf" "isnan" "ldexp" "length" "lessThan"
    "lessThanEqual" "log" "log2" "matrixCompMult" "max" "memoryBarrier" "min" "mix" "mod" "modf"
    "normalize" "not" "notEqual" "outerProduct" "packHalf2x16" "packUnorm4x8" "pow" "radians" "reflect"
    "refract" "round" "roundEven" "sign" "sin" "sinh" "smoothstep" "sqrt" "step" "tan" "tanh" "texelFetch"
    "texture" "textureGather" "textureGrad" "textureLod" "textureOffset" "textureProj" "textureSize"
    "transpose" "trunc" "uintBitsToFloat" "unpackHalf2x16" "unpackUnorm4x8" "EmitVertex" "EndPrimitive"))

((identifier) @variable.builtin
  (#match? @variable.builtin "^gl_"))

(qualifier . (identifier) @attribute)
