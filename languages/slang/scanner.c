#include "hlsl.h"

#define QUALIFIERS_OF_DIALECT QUALIFIERS_OF_HLSL "dyn", "internal", "no_diff", "private", "public", "override", "some",

#define KEYWORDS_OF_DIALECT                                                                                 \
    KEYWORDS_OF_HLSL                                                                                        \
    "This", "__attributeTarget", "__builtin_requirement", "__builtin_type", "__constraint", "__constref",   \
    "__cuda_sm_version", "__deinit", "__exported", "__extension", "__generic", "__glsl_extension",          \
    "__glsl_version", "__implicit_conversion", "__include", "__init", "__intrinsic_asm", "__intrinsic_op",  \
    "__intrinsic_type", "__magic_enum", "__magic_type", "__postfix", "__prefix", "__ref",                   \
    "__spirv_version", "__stage_switch", "__subscript", "__target_intrinsic", "__target_switch",            \
    "__wgsl_extension", "as", "associatedtype", "attribute_syntax", "defer", "each", "expand", "extension", \
    "func", "functype", "implementing", "import", "interface", "is", "let", "module", "property",           \
    "spirv_asm", "throws", "type_param", "typealias", "var", "where",

#include "_cpp.h"

CPP_SCANNER(slang)
