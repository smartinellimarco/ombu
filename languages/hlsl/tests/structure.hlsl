struct Input {
^ @class.around +2
^ @definition.struct +2
^ @fold +2
       ^^^^^ @name
             ^ @class.inside +2
    float3 position : POSITION;
};

float4 pixel(Input input) : SV_Target {
^ @fold +2
^ @function.around +2
       ^^^^^ @name
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ @definition.function
             ^^^^^^^^^^^ @parameter.around
             ^^^^^^^^^^^ @parameter.inside
                                      ^ @function.inside +2
    return float4(input.position, 1);
                  ^^^^^^^^^^^^^^ @parameter.inside
                  ^^^^^^^^^^^^^^^ @parameter.around
                                  ^ @parameter.around
                                  ^ @parameter.inside
}
