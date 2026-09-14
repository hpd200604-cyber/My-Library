Shader "Unlit/Deph Test"
{
    Properties
    {
        _BaseColor("Base Color", Color) = (1,1,1,1)
        _BaseTexture("Base Texture", 2D) = "White"{}
    }
    SubShader
    {
        Tags 
        {
            
            "RenderType"="Opaque"
            "RenderPipeline"= "UniversalPipeLine"
            "Queue" = "Geometry"
        }
        

        Pass
        {
          Tags
          {
          "LightMode" = "SRPDefaultUnlit"    
          }
          ZWrite On
          ZTest LEqual

          HLSLPROGRAM
          #pragma vertex vert
          #pragma fragment frag
          
           #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

           CBUFFER_START(UnityPerMaterial)
           float4 _BaseColor;
           float4 _BaseTexture_ST;
           CBUFFER_END
           TEXTURE2D(_BaseTexture);
           SAMPLER(sampler_BaseTexture);

           struct appdata
           {
           float4 posiotionOS : POSITION;
           float2 uv : TEXCOORD0;
           
           };
           struct v2f 
           {
               float4 positionCS : SV_POSITION;
               float2 uv : TEXCOORD0;
           };
           v2f vert (appdata v)
           {
               v2f o = (v2f)0;
               float3 position = v.positioOS.xyz;
               o.positionCS = TransformObjectToHClip(position);
               o.uv = TRANFORM_TEX(v.uv,_MainTex);
               return o;
           }
           float4 frag (v2f i) : SV_Target
           {
               half4 color = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTexture, i.uv);
               
           return color;
            }
            ENDHLSL


        }
        Pass 
        {
            Tags
            {
                "LighteMode" = "DepthOnly"
            }
            ZWrite On
            ColorMask R
            HLSLPROGRAM
            #pragma vertex DepthOnlyVert
            #pragma fragmnt depthOnlyFrag
            #include  "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
               struct appdata
           {
           float4 posiotionOS = POSITION;
        
           
           };
              struct v2f 
           {
               float4 positionCS = SV_POSITION;
              
           };
           v2f depthOnlyVert(appdata v)
           {
               
           v2f o = (v2f)0;
           o.posiotionCS = TranformObjectToHClip(v.positionOS.xyz);
           return o;
           }

           float depthOnlyFrag(v2f i) : SV_TARGET
           {
               return i.posiotionCS.z;
           }
           ENDHLSL
          
        }
        Pass
        {
        Tags
        {
        "LightMode" = "DepthNormals"    
        }    
        ZWrite On
        HLSLPROGAM
        #pragma vertex depthNormalsVert
        #pragma fragmaent depthNormalsFrag
         #include  "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
               struct appdata
           {
           float4 posiotionOS = POSITION;
            float3 normalOS :NORMAL;
           
           };
              struct v2f 
           {
               float4 positionCS = SV_POSITION;
               float3 normalWS : TEXCOOR0;
              
           };
           v2f depthNormalsVert(appdata v)
           {
               
           v2f o = (v2f)0;
           o.posiotionCS = TranformObjectToHClip(v.positionOS.xyz);
           float3 normalWS = TransformObjectToWorldNormal(v.normalOS);
           o.normalWS = NormalizeNormalPerVertex(normalWS);
           return o;

           }

           float4 depthNormalsFrag(v2f i) : SV_TARGET
           {
           float3 normalWS = NormalizeMormalPerPixel(i.normalWS);
           return float4(normalWS,0.0f);
           }
        ENDHLSL
        }
    }
}
