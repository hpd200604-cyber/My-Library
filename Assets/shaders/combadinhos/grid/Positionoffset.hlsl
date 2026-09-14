#ifndef Poff_FUNCTIONS_INCLUDED
#define Poff_FUNCTIONS_INCLUDED

float3 MaskOffset(float3 position, float3 offset)
{
    offset = offset / 10;
    position += offset;

    return position;
}

#endif