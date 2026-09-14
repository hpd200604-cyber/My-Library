#ifndef COLOR_FUNCTIONS_INCLUDED
#define COLOR_FUNCTIONS_INCLUDED

float4 WhiteFlash(float4 color, float amount, float4 Dmcolor)
{

    return lerp(color, Dmcolor, amount);
}

#endif