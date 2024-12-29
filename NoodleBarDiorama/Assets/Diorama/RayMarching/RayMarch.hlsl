
#define MAX_STEPS 100
#define MAX_DIST 100.0
#define SURF_DIST 0.01

#ifndef MYHLSLINCLUDE_INCLUDED
#define MYHLSLINCLUDE_INCLUDED

float GetDist(float3 p)
{
    float4 s = float4(0, 1, 6, 1); // Sphere: center (0, 1, 6), radius 1
    float sphereDist = length(p - s.xyz) - s.w;
    float planeDist = p.y; // Plane at y=0

    return min(sphereDist, planeDist);
}

void RayMarch_float(float3 ro, float3 rd, out float dO)
{
    dO = 0.0;

    for (int i = 0; i < MAX_STEPS; i++)
    {
        float3 p = ro + rd * dO;
        float dS = GetDist(p);
        dO += dS;

        if (dO > MAX_DIST || dS < SURF_DIST)
        {
            break;
        }
    }
}

void GetNormal_float(float3 p, out float n)
{
    float d = GetDist(p);
    float2 e = float2(0.01, 0.0);

    n = d - float3(
        GetDist(p - float3(e.x, e.y, e.y)),
        GetDist(p - float3(e.y, e.x, e.y)),
        GetDist(p - float3(e.y, e.y, e.x))
    );

    n = normalize(n);
}

void CompareValues_float(float d, float otherDistance, float dif, out float outDif)
{
    outDif = dif;
    if (d < otherDistance)
    {
        outDif *= 0.1;
    }
}

#endif