#ifndef OPACITY_INCLUDED
#define OPACITY_INCLUDED

float4 opacity (float4 color,float alpha)
{
    color.a *= alpha;
    return color;
}

#endif 