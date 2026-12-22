// Menus::OptionGameSettings::SetOrientation. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami supports landscape left (0), landscape right (1) and automatic (2)
// orientation; only a fixed orientation clears the automatic flag.

namespace glitch {
namespace video {
enum E_ORIENTATION { EOO_0, EOO_90, EOO_180, EOO_270 };
}  // namespace video
}  // namespace glitch

class GS3DStuff {
public:
    static void SetCurrentOrientation(glitch::video::E_ORIENTATION orientation);

    static bool b_isAutoOri;
};

namespace Menus {

class OptionGameSettings {
public:
    struct stGameSetting {
        enum eOrientation { LandscapeLeft, LandscapeRight, Automatic };
    };

    static void SetOrientation(stGameSetting::eOrientation orientation);
};

void OptionGameSettings::SetOrientation(stGameSetting::eOrientation orientation)
{
    if (orientation == stGameSetting::LandscapeRight) {
        GS3DStuff::SetCurrentOrientation(glitch::video::EOO_90);
        GS3DStuff::b_isAutoOri = false;
    } else if (orientation == stGameSetting::Automatic) {
        GS3DStuff::b_isAutoOri = true;
    } else if (__builtin_expect(orientation != stGameSetting::LandscapeLeft, 0)) {
        return;
    } else {
        GS3DStuff::SetCurrentOrientation(glitch::video::EOO_270);
        GS3DStuff::b_isAutoOri = orientation;
    }
}

}  // namespace Menus
