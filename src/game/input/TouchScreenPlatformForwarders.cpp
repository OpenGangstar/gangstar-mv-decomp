// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenIPhone.cpp (getTouchIDInRegion/isRegionPressed; the
// TouchScreenIPhone pair moved to the TouchScreenIPhone.cpp TU unit).
// MIT notice retained in ../world/WCH-LICENSE.txt. The Android variants and
// bound getters are reconstructed from Miami retail assembly. The TouchScreenGlf
// bound getters moved to the TouchScreenBase.cpp TU unit.
// The TouchScreenAndroid ones are in tu-touch-screen-android.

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

}
