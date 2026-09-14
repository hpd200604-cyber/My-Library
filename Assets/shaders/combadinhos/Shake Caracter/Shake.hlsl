#ifndef SHAKE_FUNCTIONS_INCLUDED
#define SHAKE_FUNCTIONS_INCLUDED

float3 ShakeD(float3 position, float shakeamount, float speed)
{
    float offset = sin(_Time.y * speed) * shakeamount;

    position.x += offset;

    return position;
}

#endif