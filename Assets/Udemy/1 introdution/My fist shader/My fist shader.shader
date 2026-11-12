Shader "Unlit/My fist shader"
{
    Properties
    {
       _myColor ("exemplo cor", color) = (0,0,0,0)
       _myEmission ("exemplo emission", color) = (0,0,0,0)
       _myNormal ("exemplo normal", color) = (0,0,0,0)
    }
    SubShader
    {
        Tags { "RenderType"="Opaque"
                "RenderPipeline" = "UniversalPipeline"
            "Queue" = "Geometry"}
        

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
         
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            CBUFFER_START(UnityPerMaterial)
            half4 _myColor;
            half4 _myEmission;
            half4 _myNormal;
            CBUFFER_END
            struct appdata
            {
                float4 positionOS : POSITION;
            };

            struct v2f
            {
          
                float4 positionCS : SV_POSITION;
            };

      

            v2f vert (appdata v)
            {
          v2f o = (v2f)0;
          o.positionCS = TransformObjectToHClip(v.positionOS.xyz);
          return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                half3 albedo = _myColor.rgb;
                half3 emission = _myEmission.rgb;
                half3 normal = _myNormal.rgb;
                half3 finalColor = albedo + emission + normal;
           return half4 (finalColor,1);
            }
            ENDHLSL
        }
    }
}
