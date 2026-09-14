Shader "Unlit/CustomLighing"
{
    Properties
    {
        [MainColor] _BaseColor("Base Color", Color) = (1, 1, 1, 1)
        [MainTexture] _BaseMap("Base Map", 2D) = "white" {}
        _ambientLighting("Ambient Lighting", Color) = (0.2, 0.2, 0.2, 0)
        _Glossiness("Glossiness", float) =1
    }

    SubShader
    {
        Tags {
            "RenderPipeline" = "UniversalPipeline"
            "RenderType" = "Opaque"
            "Queue" = "Geometry"}

        Pass
        {
            Tags
            {
            "lightMode" = "SRPDefaultUnity"
                
            }
            ZWrite On
            ZTest Lequal
            HLSLPROGRAM

            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            CBUFFER_START(UNityPerMaterial)
            float4 _BaseColor;
            float4 _BaseTexture_ST;
            float3 _ambientLighting;
            float _Glossiness;
            CBUFFER_END
            TEXTURE2D(_BaseTexture);
            SAMPLER(sampler_BaseTexture);
            struct appdata
            {
                float4 positionOS : POSITION;
                float2 uv : TEXCOORD0;
                float3 normalOS : NORMAL;
            };

            struct v2f
            {
                float4 positionCS : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
                float3 positionWS : TEXCOORD2;
                float3 viewWS : TEXCOORD3;
            };

            v2f vert(appdata v)
            {
              v2f o = (v2f)0;
              o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
              o.uv = TRANSFORM_TEX(v.uv, _BaseTexture);
              o.normalWS = TransformObjectToWorldNormal(v.normalOS);
              o.positionWS = TransformObjectToWorld(v.positionOS.xyz);
              o.viewWS = GetWorldSpaceViewDir(o.positionWS);
              return o;
            }

            float4 frag(v2f i) : SV_Target
            {   float3 normalWS = NormalizeNormalPerPixel(i.normalWS);
                float3 viewWS = normalize(i.viewWS);
                float4 shadowCoord = TransformWorldToShadowCoord(i.positionWS);
                Light mainLight = GetMainLight(shadowCoord);
                float3 mainLightColor = mainLight.distanceAttenuation * mainLight.shadowAttenuation * mainLight.color;
                float3 ambientLighing = _ambientLighting;

                float3 difusseLighting = saturate(dot(normalWS, mainLight.direction))* mainLightColor;

                float3 reflectedVector = reflect(-mainLight.direction,normalWS);
                float3 specularLighting =  pow(saturate(dot(reflectedVector,viewWS)),_Glossiness)*mainLightColor ;

                float4 baseColor = SAMPLE_TEXTURE2D(_BaseTexture,sampler_BaseTexture,i.uv)* _BaseColor;
                float3 finalColor = (ambientLighing + difusseLighting)* baseColor.rgb + specularLighting;

               
                return float4(finalColor,baseColor.a);
              
            }
            ENDHLSL
        }
    }

}
