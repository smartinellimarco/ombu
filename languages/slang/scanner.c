#include "hlsl.h"

#define QUALIFIERS_OF_DIALECT QUALIFIERS_OF_HLSL "dyn", "internal", "no_diff", "private", "public", "override", "some",

#define KEYWORDS_OF_DIALECT                                                                                 \
    KEYWORDS_OF_HLSL                                                                                        \
    "This", "__constraint", "__exported", "__extension", "__generic", "__include", "__init", "__intrinsic_asm", "__subscript", \
        "__stage_switch", "__target_switch", "as", "associatedtype", "defer", "each", "expand", "extension",   \
        "func", "implementing", "import", "interface", "is", "let", "module", "property", "spirv_asm",         \
        "throws", "type_param", "typealias", "var", "where",

#include "_cpp.h"

CPP_SCANNER(slang)
