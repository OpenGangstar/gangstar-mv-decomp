// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenIPhone.cpp (getTouchIDInRegion/isRegionPressed).
// MIT notice retained in ../world/WCH-LICENSE.txt. The Android variants and
// bound getters are reconstructed from Miami retail assembly. The TouchScreenGlf
// bound getters moved to the TouchScreenBase.cpp TU unit.
// Miami TouchScreenAndroid stores its bounds as shorts at +472..+478.

namespace glitch {
namespace core {
template <class T>
class rect;
}
}  // namespace glitch

class TouchScreenBase {
public:
    long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    bool isRegionPressed(const glitch::core::rect<float>& region) const;
};

class TouchScreenIPhone : public TouchScreenBase {
public:
    long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    bool isRegionPressed(const glitch::core::rect<float>& region) const;
};

class TouchScreenAndroid : public TouchScreenBase {
public:
    long getTouchIDInRegion(const glitch::core::rect<float>& region) const;
    bool isRegionPressed(const glitch::core::rect<float>& region) const;
    short getLeftBound() const;
    short getRightBound() const;
    short getTopBound() const;
    short getBottomBound() const;

private:
    unsigned char unobserved0[472];
    short left;    // +472
    short right;   // +474
    short top;     // +476
    short bottom;  // +478
};

long TouchScreenIPhone::getTouchIDInRegion(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::getTouchIDInRegion(region);
}

bool TouchScreenIPhone::isRegionPressed(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::isRegionPressed(region);
}

long TouchScreenAndroid::getTouchIDInRegion(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::getTouchIDInRegion(region);
}

bool TouchScreenAndroid::isRegionPressed(const glitch::core::rect<float>& region) const
{
    return TouchScreenBase::isRegionPressed(region);
}

short TouchScreenAndroid::getLeftBound() const
{
    return left;
}

short TouchScreenAndroid::getRightBound() const
{
    return right;
}

short TouchScreenAndroid::getTopBound() const
{
    return top;
}

short TouchScreenAndroid::getBottomBound() const
{
    return bottom;
}
