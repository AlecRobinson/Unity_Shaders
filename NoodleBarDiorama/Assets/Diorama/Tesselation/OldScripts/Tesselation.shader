//https://www.patreon.com/posts/45320078
//https://www.youtube.com/watch?app=desktop&v=aLzUJRQHLWc&t=0s

Shader "Alec/Tessellation" {
    /*
    Properties {
        _FactorEdge("Edge factors", Vector) = (1, 1, 1, 0)
        _FactorInside("Inside factor", Float) = 1
    }

    SubShader{
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass {
            HLSLPROGRAM
            #pragma target 5.0 // 5.0 is required for tessellation

            #pragma vertex Vertex
            #pragma hull Hull
            #pragma domain Domain
            #pragma fragment Fragment
            //#include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
            //#include "Packages/com.unity.render-pipelines.high-definition/Runtime/Lighting/Lighting.hlsl"
            #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Common.hlsl"
            //#include "Packages/com.unity.render-pipelines.high-definition/Runtime/RenderPipeline/ShaderPass/VertMesh.hlsl"
            //#include "Packages/com.unity.render-pipelines.high-definition/Runtime/RenderPipeline/ShaderPass/VaryingMesh.hlsl"
            #include "Packages/com.unity.render-pipelines.high-definition/Runtime/RenderPipeline/ShaderPass/ShaderPass.cs.hlsl"
            #include "Packages/com.unity.render-pipelines.high-definition/Runtime/RenderPipeline/ShaderPass/FragInputs.hlsl"
            #include "Packages/com.unity.render-pipelines.high-definition/Runtime/ShaderLibrary/ShaderVariables.hlsl"
     
            float3 _FactorEdge;
            float _FactorInside;

            struct Attributes {
                float3 positionOS : POSITION;
                float3 normalOS : NORMAL;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct TessellationControlPoint {
                float3 positionWS : INTERNALTESSPOS;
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
            [outputcontrolpoint(3)] //Triangles have three points
            [outputtopology("triangle_cw")] //Signal we're outputting triangles
            [patchconstantfunc("PatchConstantFunction")] //Register the patch constant function
            [partitioning("integer")] //Select a partitioning mode: integer, fractional_odd, fractional_even or pow2
            TessellationControlPoint Hull(
                InputPatch<TessellationControlPoint, 3> patch, //Input triangle
                uint id : SV_OutputControlPointID){ //Vertex index on the triangle
            
                return patch[id];
            }

            struct TessellationFactors{
                float edge[3] : SV_TessFactor;
                float inside : SV_InsideTessFactor;
            };

            //The patch constant function runs once per trianlge, or "patch"
            //It runs in parallel to the hull function
            TessellationFactors PatchConstantFunction(
                InputPatch<TessellationControlPoint, 3> patch){
                UNITY_SETUP_INSTANCE_ID(patch[0]); //Set up instancing
                //Calculate tessellation factors
                TessellationFactors f;
                f.edge[0] = _FactorEdge.x;
                f.edge[1] = _FactorEdge.y;
                f.edge[2] = _FactorEdge.z;
                f.inside = _FactorInside;
                return f;
            }
        
            //Domain
            struct Interpolators{
                float3 normalWS : TEXCOORD0;
                float positionWS : TEXCOORD1;
                float positionCS : SV_POSITION;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };
            
            //Call this macro to interpolate between a triangle patch, passing the field name
            #define BARYCENTRIC_INTERPOLATE(fieldNAME) \
            patch[0].fieldName * barycentricCoordinates.x + \
            patch[1].fieldName * barycentricCoordinates.y + \
            patch[2].fieldName * barycentricCoordinates.z
            
            //The domain function runs once per vertex in the final, tessellated mesh
            //Use it to reposition vertices and prepare for the fragment stage
            [domian("tri")] //Signal we're inputting triangles
            Interpolators Domain(
                TessellationFactors factors, //The output of the patch constant function
                OutputPatch<TessellationControlPoint, 3> patch, //The input triangle
                float3 barycentricCoordinates : SV_DomainLocation){ //The barycentric coordinates of the vertex on the triangle

                Interpolators output;
                float3 positionWS = BARYCENTRIC_INTERPOLATE(positionWS);
                float3 normalWS = BARYCENTRIC_INTERPOLATE(normalWS);

                output.positionCS = TransformWorldToHClip(positionWS);
                output.normalWS = normalWS;
                output.positionWS = positionWS;

                return output;
            }
            
            float4 Fragment(Interpolators input) : SV_Target
            {
                return float(1, 1, 1, 1);
            }

        ENDHLSL
        }
    }
   */
}