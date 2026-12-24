CBUFFER_START(Camera)
^^^^^^^^^^^^^ @keyword.storage.type
              ^^^^^^ @type
    float4 _Color;
    ^^^^^^ @type.builtin
           ^^^^^^ @variable.other.member
CBUFFER_END
^^^^^^^^^^^ @keyword.storage.type

TEXTURE2D(_Main);
^^^^^^^^^ @function
          ^^^^^ @variable
SAMPLER(sampler_Main);
^^^^^^^ @function
        ^^^^^^^^^^^^ @variable
RWTexture3D<unorm float4> _Out : register(u0);
^^^^^^^^^^^ @type.builtin
            ^^^^^ @keyword.storage.modifier
                  ^^^^^^ @type.builtin
                          ^^^^ @variable
                                 ^^^^^^^^ @attribute
                                          ^^ @constant

#pragma kernel Main
^^^^^^^ @keyword.directive
[numthreads(8, 8, 1)]
 ^^^^^^^^^^ @attribute
            ^ @constant.numeric.integer
               ^ @constant.numeric.integer
                  ^ @constant.numeric.integer
void Main(uint3 id : SV_DispatchThreadID)
^^^^ @type.builtin
     ^^^^ @function
          ^^^^^ @type.builtin
                ^^ @variable.parameter
                     ^^^^^^^^^^^^^^^^^^^ @attribute
{
    UNITY_SETUP(id);
    ^^^^^^^^^^^ @function
                ^^ @variable.parameter
#if SHADOWS
^^^ @keyword.directive
    ^^^^^^^ @constant
    if (id.x > 4) {
    ^^ @keyword.control.conditional
        ^^ @variable.parameter
           ^ @variable.other.member
             ^ @operator
               ^ @constant.numeric.integer
#else
^^^^^ @keyword.directive
    if (id.x > 8) {
    ^^ @keyword.control.conditional
        ^^ @variable.parameter
           ^ @variable.other.member
             ^ @operator
               ^ @constant.numeric.integer
#endif
^^^^^^ @keyword.directive
        float4 sample = SAMPLE_TEXTURE2D(_Main, sampler_Main, id.xy);
        ^^^^^^ @type.builtin
               ^^^^^^ @variable
                      ^ @operator
                        ^^^^^^^^^^^^^^^^ @function
                                         ^^^^^ @variable
                                                ^^^^^^^^^^^^ @variable
                                                              ^^ @variable.parameter
                                                                 ^^ @variable.other.member
        _Out[id] = sample.x * _Color;
        ^^^^ @variable
             ^^ @variable.parameter
                 ^ @operator
                   ^^^^^^ @variable
                          ^ @variable.other.member
                            ^ @operator
                              ^^^^^^ @variable
    }
    [unroll]
     ^^^^^^ @attribute
    for (int i = 0; i < 4; i++) { }
    ^^^ @keyword.control.repeat
         ^^^ @type.builtin
             ^ @variable
               ^ @operator
                 ^ @constant.numeric.integer
                    ^ @variable
                      ^ @operator
                        ^ @constant.numeric.integer
                           ^ @variable
                            ^^ @operator
}
