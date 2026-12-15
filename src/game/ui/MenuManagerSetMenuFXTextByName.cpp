// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:344. See src/game/world/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
};

class MenuManager {
public:
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool resize);
    void setMenuFXText(const char* name, const char* text, bool html, bool resize);

private:
    unsigned char unobserved0[180];
    RenderFX* menuFX;  // +180
};

void MenuManager::setMenuFXText(const char* name, const char* text, bool html, bool resize)
{
    setMenuFXText(menuFX->Find(name), text, html, resize);
}
