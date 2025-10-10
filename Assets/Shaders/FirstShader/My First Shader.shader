// Upgrade NOTE: replaced 'mul(UNITY_MATRIX_MVP,*)' with 'UnityObjectToClipPos(*)'

Shader "Custom/My First Shader"
{
    Properties
    {
        _Tint ("Tint", Color) = (1,1,1,1)
    }
    SubShader
    {
        Pass
        {
            CGPROGRAM
            #pragma vertex MyVertexProgram
            #pragma fragment MyFragmentProgram

            #include "UnityCG.cginc"

            float4 _Tint;

            float4 MyVertexProgram(float4 position: POSITION,
                                   out float3 localPosition : TEXCOORD0) : SV_POSITION
            {
                localPosition = position.xyz;
                return UnityObjectToClipPos(position);
            }

            float4 MyFragmentProgram(float4 position : SV_POSITION, float3 localPosition : TEXCOORD0) : SV_Target
            {
                float2 grid = floor(abs(localPosition.xy) * 100.0);
                float checker = fmod(grid.x + grid.y, 2.0);
                            if (checker < 1.0)
                {
                    return float4(0, 0, 0, 1);
                }
                else
                {
                    return float4(1, 1, 1, 1);
                }
            }
            ENDCG
        }
    }
}