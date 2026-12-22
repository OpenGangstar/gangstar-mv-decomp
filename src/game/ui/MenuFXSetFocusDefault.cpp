// MenuFX::SetFocusDefault. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {

class character;

template <class T>
class array {
public:
    T* elements;
    int size;
    int capacity;
};

}  // namespace gameswf

class RenderFX {
public:
    const gameswf::array<gameswf::character*>& FindCharacters(gameswf::character* root,
                                                              const char* prefix, int flags);
    void SetFocus(gameswf::character* character, int flags);
    void ResetFocus(int flags);

protected:
    unsigned char unknown0[64];
    gameswf::character* context;  // 64
};

class MenuFX : public RenderFX {
public:
    void SetFocusDefault();
};

static const char widgetButtonPrefix[] = "btn";

void MenuFX::SetFocusDefault()
{
    const gameswf::array<gameswf::character*>& buttons =
        FindCharacters(context, widgetButtonPrefix, 3);
    if (buttons.size > 0)
        SetFocus(buttons.elements[0], 0);
    else
        ResetFocus(0);
}
