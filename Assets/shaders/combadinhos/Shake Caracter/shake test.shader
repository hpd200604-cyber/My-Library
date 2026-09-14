Shader "Unlit/shake test"
{
   Properties
   {
    _MainTex ("Texture" , 2D) = "white" {}
    _DamageColor("Damage Color", Color) = (1,1,1,1)
  

    _ShakeAmount ("Shake Amount", float) =0
    _Speed("Speed", float) =0
   }

   SubShader
   {
    Tags
    {
        "RenderPipeline" = "UniversalPipeline"
        "RenderType" ="Transparent"
        "Queue" = "Transparent"
    }
    Blend SrcAlpha OneMinusSrcAlpha
    ZWrite Off
  

    Pass
    {
        HLSLPROGRAM 
        #pragma vertex vert
        #pragma fragment frag
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include "shake.hlsl"
        TEXTURE2D (_MainTex);
        SAMPLER(sampler_MainTex);

        CBUFFER_START(UnityPerMaterial)
        float4 _MainTex_ST;
        float _Speed;

        float _ShakeAmount;


        CBUFFER_END

        
        

        struct appdata
        {
            float4 positionOS : POSITION;
            float2 uv : TEXCOORD0;

        };
        struct v2f
        {
            float4 positionCS : SV_POSITION;
            float2 uv : TEXCOORD0;
            
        

        };

        v2f vert(appdata v)
        {
            v2f o = (v2f)0;
          float3 position = v.positionOS.xyz;

            position = ShakeD(position, _ShakeAmount,_Speed);

            o.positionCS = TransformObjectToHClip(position);
            o.uv =TRANSFORM_TEX(v.uv, _MainTex);
            
            return o;
        }
        float4 frag (v2f i) : SV_Target
        {
            half4 color = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, i.uv);
           
            return color;
        }

        ENDHLSL
    }



   }
}
