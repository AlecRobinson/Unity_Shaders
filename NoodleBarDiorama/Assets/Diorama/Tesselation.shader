Shader "Custom/Tessellation"
{
    Properties
    {
        _FactorEdge("Edge factors", Vector) = (1, 1, 1, 0)
        _FactorInside("Inside factor", Float) = 1
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass{
            HLSLPROGRAM
            #pragma target 5.0 // 5.0 is required for tessellation

            #pragma vertex Vertex
            #pragma hull Hull
            #pragma domain Domain
            #pragma fragment Fragment
            #include "Packages/com.unity.render-piplines.universal/ShaderLibrary/Lighting.hlsl"
        }

        struct Attributes {
            float3 positionOS : POSITION;
            float3 normalOS : NORMAL;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };

        struct TessellationControlPoint {
            float3 positionWS : INTERNAL TESSPOS;
            float3 normalWS : NORMAL;
            UNITY_VERTEX_INPUT_INSTANCE_ID
        };

        TessellationControlPoint Vertex(Attributes input){
            TessellationControlPoint output;

            UNITY_SETUP_INSTANCE_ID(input);
            UNITY_TRANSFER_INSTANCE_ID(input, output);

            VertexPositionInputs posnInputs = GetVertexPositionInputs(input.positionOS);
            VertexNormalInputs normalInputs = GetVertexNormalInputs(input.normalOS);

            output.positionWS = posnInputs.positionWS;
            output.normalWS = normalInputs.normalWS;
            return output;
        }

        //The hull function runs once per vertex.You can use it to modify Vertex
        // data based on values in the entire triangle
        [domain("tri")] //Singnal we're inputting triangles

        //Continue from slide 26
    }
    FallBack "Diffuse"
}
