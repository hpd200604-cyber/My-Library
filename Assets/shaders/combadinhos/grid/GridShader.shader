Shader "Custom/GridShader"
{
    Properties
    {
        _Color ("Color", Color) = (1,1,1,1)
        _AboveColor ("AboveColor", Color) = (1,0,0,1)
        _MainTex ("Albedo (RGB)", 2D) = "white" {}
        _offset ("Above Offset", vector) = (0.5,0.5,0.5)
    }
    SubShader
    {
        Tags { "RenderType"="Transparent"
                "Queue" = "Transparent"
                "RenderPipeline" = "UniversalPipeline"}
        
          
        Pass 
        {
              Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off

        HLSLPROGRAM    
        #pragma vertex Avert
        #pragma fragment Afrag
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include  "Positionoffset.hlsl"
        TEXTURE2D (_MainTex);
        SAMPLER(sampler_MainTex);
        CBUFFER_START(UnityPerMaterial)
        float4 _MainTex_ST;
        float4 _Color;
        float4 _AboveColor;
        float3 _offset;
        CBUFFER_END

        struct Aboveappdata
        {
        float4 positionOS : POSITION;
        float2 uv: TEXCOORD0;
        };
        struct v2f
        {
        float4 positionCS : SV_POSITION;
        float2 uv : TEXCOORD0;
        };


        v2f Avert(Aboveappdata v)
        {
        v2f o = (v2f) 0;
            float3 position = v.positionOS.xyz;
            position = MaskOffset(position, _offset);
            o.positionCS = TransformObjectToHClip(position);
            o.uv = TRANSFORM_TEX(v.uv, _MainTex);
            return o;
        }
        float4 Afrag(v2f i): SV_Target
        {
        half4 color = _AboveColor;
        return color;
        }
        ENDHLSL
        }
          Pass 
        {
              Blend SrcAlpha OneMinusSrcAlpha
            ZWrite Off

        HLSLPROGRAM    
        #pragma vertex vert
        #pragma fragment frag
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        TEXTURE2D (_MainTex);
        SAMPLER(sampler_MainTex);
        CBUFFER_START(UnityPerMaterial)
        float4 _MainTex_ST;
        float4 _Color;
        float4 _AboveColor;
        float3 _offset;
        CBUFFER_END

        struct appdata
        {
        float4 positionOS : POSITION;
        float2 uv: TEXCOORD0;
        };
        struct v2f
        {
        float4 positionCS : SV_POSITION;
        float2 uv : TEXCOORD0;
        };


        v2f vert(appdata v)
        {
        v2f o = (v2f) 0;
            float3 position = v.positionOS.xyz;
           
            o.positionCS = TransformObjectToHClip(position);
            o.uv = TRANSFORM_TEX(v.uv, _MainTex);
            return o;
        }
        float4 frag(v2f i): SV_Target
        {
        return _Color;
        }
        ENDHLSL
        }
    }   

}