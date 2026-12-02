// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AccelerometerBase.cpp and AccelerometerBase.h.
// Reference license retained in ../rendering/WCH-LICENSE.txt.

// Partial storage view through maxX. Names and float declarations follow
// the reference; clear itself establishes only 32-bit bit-preserving copies.
// Complete virtual layout, class extent and coordinate meanings are provisional.
class AccelerometerBase {
    const void* vtable;
    float x;
    float y;
    float z;
    float baselineX;
    float baselineY;
    float baselineZ;
    float minX;
    float minY;
    float minZ;
    float maxX;
public:
    void clear();
};

void AccelerometerBase::clear()
{
    baselineX = x;
    baselineY = y;
    baselineZ = z;
    minX = maxX = z;
}
