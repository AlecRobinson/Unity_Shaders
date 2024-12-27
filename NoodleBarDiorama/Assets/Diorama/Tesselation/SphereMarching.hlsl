#ifndef SPHERE_MARCHING
#define SPHERE_MARCHING

float SDF_Sphere(float3 p) {
    return length(p) - 1.0; // Sphere with radius 1
}

float3 CalculateNormal(float3 p) {
    float d = SDF_Sphere(p);
    float3 e = float3(0.01, 0, 0);
    return normalize(float3(
        SDF_Sphere(p + e.xyy) - d,
        SDF_Sphere(p + e.yxy) - d,
        SDF_Sphere(p + e.yyx) - d
    ));
}

float RayMarch(float3 ro, float3 rd) {
    float totalDistance = 0.0;
    const int maxSteps = 100;
    const float minDist = 0.001; // Stop condition
    const float maxDist = 100.0;

    for (int i = 0; i < maxSteps; i++) {
        float3 pos = ro + rd * totalDistance;
        float d = SDF_Sphere(pos);
        if (d < minDist) {
            return totalDistance; // Hit
        }
        totalDistance += d;
        if (totalDistance > maxDist) {
            return -1.0; // Miss
        }
    }
    return -1.0; // Miss
}

#endif // SPHERE_MARCHING