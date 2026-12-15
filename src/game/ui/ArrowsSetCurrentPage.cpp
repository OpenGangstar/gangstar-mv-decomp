// Reconstructed from Miami retail assembly. Field names follow the WCH
// Widgets::Arrows declaration (gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:400; see src/game/world/WCH-LICENSE.txt).
//
// Steps the arrow page backward or forward with wrap-around and plays menu
// sound 95 when more than one page exists. Partial ABI views only.

namespace glitch { namespace core { template<class T> class vector3d; } }

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int, const glitch::core::vector3d<float>*, bool, int);
};

namespace Widgets {
class Arrows {
public:
    void SetCurrentPage(bool previous);

private:
    void* vtable;
    unsigned char unknown4[16];
    int pageCount;   // +20
    int currentPage; // +24
};
}

void Widgets::Arrows::SetCurrentPage(bool previous)
{
    if (previous) {
        if (pageCount > 1)
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        if (pageCount > 0) {
            --currentPage;
            if (currentPage < 0)
                currentPage = pageCount - 1;
        }
    } else {
        if (pageCount > 1)
            SoundManager::getInstance()->fireAndForget(95, 0, false, 0);
        if (pageCount > 0)
            currentPage = (currentPage + 1) % pageCount;
    }
}
