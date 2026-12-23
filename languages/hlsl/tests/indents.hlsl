cbuffer Camera : register(b0) {
    float4x4 view;
};

struct Input {
    float3 position : POSITION;
    float2 uv : TEXCOORD0;
};

float4 pixel(Input input) : SV_Target {
    float4 color = albedo.Sample(
        linearSampler,
        input.uv
    );
    if (color.a < 0.1) {
        discard;
    }
    for (int i = 0; i < 4; i++) {
        color += i;
    }
    return color;
}
CBUFFER_START(UnityPerMaterial)
    float4 color;
CBUFFER_END
sampler smooth = sampler_state {
    MipFilter = LINEAR;
};
technique blur {
    pass P0 {
        VertexShader = compile vs_2_0 vertex();
    }
}
