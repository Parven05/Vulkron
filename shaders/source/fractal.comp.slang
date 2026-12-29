RWTexture2D<float4> image;

[shader("compute")]
[numthreads(16, 16, 1)]
void main(uint3 dispatchThreadID: SV_DispatchThreadID)
{
    uint2 size;
    image.GetDimensions(size.x, size.y);
    int2 texelCoord = int2(dispatchThreadID.xy);

    if (texelCoord.x >= (int)size.x || texelCoord.y >= (int)size.y)
        return;

    float2 uv = (float2(texelCoord) / float2(size)) * 3.0 - float2(2.1, 1.5);

    float2 z = float2(0.0, 0.0);
    float2 c = uv;
    float iterations = 0.0;
    const float maxIterations = 64.0;

    for (float i = 0.0; i < maxIterations; i++)
    {
        float x = (z.x * z.x - z.y * z.y) + c.x;
        float y = (2.0 * z.x * z.y) + c.y;
        z = float2(x, y);

        if (length(z) > 2.0)
            break;
        iterations++;
    }

    float colorValue = iterations / maxIterations;

    float3 finalColor = float3(
        pow(colorValue, 3.0),
        pow(colorValue, 1.5),
        colorValue
    );

    image[texelCoord] = float4(finalColor, 1.0);
}
