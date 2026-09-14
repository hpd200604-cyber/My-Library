Shader "Unlit/Silhuet"
{
    Properties
    {
        _ForegroundColor("Foreground Color", color) = (0,0,0,0)
        _BackgroundColor("Background color", color) = (1,1,1,1)
    }
    SubShader
    {
        Tags {
            "RenderPipeline" = "UniversalPipeline"
            "RenderType"="Transparent"
            "Queue" = "Transparent"
            }
        

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
        

             #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
             #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DeclareDepthTexture.hlsl"
             
            CBUFFER_START(UnityPerMaterial)
            float4 _ForegroundColor;
            float4 _BackgroundColor;
            CBUFFER_END
              struct appdata
            {
                float4 positionOS : POSITION;
            };

            struct v2f
            {
                float4 positionSS : TEXCOORD0;
                float4 positionCS : SV_POSITION;
            };


            v2f vert (appdata v)
            {
                v2f o = (v2f)0;
                o.positionCS =TransformObjectToHClip(v.positionOS.xyz);
                o.positionSS = ComputeScreenPos(o.positionCS);
                return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                float2 screenUV = i.positionSS.xy / i.positionSS.w;
                float rawDepth = SampleSceneDepth(screenUV);
                return lerp(_ForegroundColor, _BackgroundColor, rawDepth);
              
            }
           ENDHLSL
        }
    }
}
