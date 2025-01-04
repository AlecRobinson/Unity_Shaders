Shader "Unlit/RayMarch"
{
    Properties 
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Resolution ("Resolution", Vector) = (1920, 1080, 0, 0)
        _CustomTime ("Time", Float) = 0
    }
    SubShader 
    {
        Tags { "RenderType"="Opaque" }
        Pass 
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "UnityCG.cginc"

            struct appdata_t
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            float4 _Resolution;
            float _CustomTime;

            #define MAX_STEPS 100
            #define MAX_DIST 100.0
            #define SURF_DIST 0.01

            v2f vert(appdata_t v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            //Sets up a sphere and plane ready for the ray march
            float GetDist(float3 p)
            {
                float4 s = float4(0, 1, 6, 1); // Sphere: center (0, 1, 6), radius 1
                float sphereDist = length(p - s.xyz) - s.w;
                float planeDist = p.y; // Plane at y=0

                return min(sphereDist, planeDist);
            }

            //Perform a ray march function using the camera position and ray direction
            float RayMarch(float3 ro, float3 rd)
            {
                float dO = 0.0;
                for (int i = 0; i < MAX_STEPS; i++)
                {
                    float3 p = ro + rd * dO;
                    float dS = GetDist(p);
                    dO += dS;
                    if (dO > MAX_DIST || dS < SURF_DIST)
                        break;
                }
                return dO;
            }

            //Calcualte the normals of the points hit to apply lighting
            float3 GetNormal(float3 p)
            {
                float d = GetDist(p);
                float2 e = float2(0.01, 0.0);

                float3 n = d - float3(
                                GetDist(p - float3(e.x, e.y, e.y)),
                                GetDist(p - float3(e.y, e.x, e.y)),
                                GetDist(p - float3(e.y, e.y, e.x))
                            );

                return normalize(n);
            }

            //Calculate the lighting of the object to give 3d effect using time as a changing variable
            float GetLight(float3 p)
            {
                float3 lightPos = float3(0, 5, 6);
                lightPos.xz += float2(sin(_CustomTime), cos(_CustomTime)) * 2.0;
                float3 l = normalize(lightPos - p);
                float3 n = GetNormal(p);

                float dif = clamp(dot(n, l), 0.0, 1.0);
                float d = RayMarch(p + n * SURF_DIST * 2.0, l);
                if (d < length(lightPos - p))
                    dif *= 0.1;

                return dif;
            }

            //Main body of shader
            float4 frag(v2f i) : SV_Target
            {
                float2 uv = (i.uv - 0.5) * (_Resolution.xy / _Resolution.y);

                float3 col = float3(0, 0, 0);

                float3 ro = float3(0, 1, 0); // Camera position
                float3 rd = normalize(float3(uv.x, uv.y, 1.0)); // Ray direction

                float d = RayMarch(ro, rd);

                float3 p = ro + rd * d;     //Calculate the point

                float dif = GetLight(p);
                col = float3(dif, dif, dif);


                dif = max(0.0, 1.0 - d / 100.0); // Example lighting/diffuse calculation
                col = col.rgb * dif; // Multiply color by brightness

                return float4(col, 1.0);
            }
            ENDCG
        }
    }
FallBack"Diffuse"
}
