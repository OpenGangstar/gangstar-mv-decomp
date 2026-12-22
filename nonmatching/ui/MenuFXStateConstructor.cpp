// MenuFX::State::State(const char*). Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuState.cpp:725
// (see src/game/rendering/WCH-LICENSE.txt). Retail keeps only the C2 body.
// Both weak_ptr resets call the IPA clone of weak_ptr<character>::operator=(0).

namespace gameswf {
class character;
struct weak_proxy;

template <typename T>
class weak_ptr {
public:
    weak_ptr() : m_proxy(0), m_ptr(0) {}

private:
    weak_proxy* m_proxy;
    T* m_ptr;
};
}  // namespace gameswf

void WeakCharacterResetClone(gameswf::weak_ptr<gameswf::character>* self)
    __asm__("_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_.clone.0");

class MenuFX {
public:
    class State {
    public:
        State(const char* stateName);
        virtual ~State();

    protected:
        int unknown4;
        char name[64];                                     // +8
        gameswf::weak_ptr<gameswf::character> firstCharacter;   // +72
        gameswf::weak_ptr<gameswf::character> secondCharacter;  // +80
        int unknown88;
    };
};

MenuFX::State::State(const char* stateName)
{
    __builtin_strcpy(name, stateName);
    WeakCharacterResetClone(&firstCharacter);
    WeakCharacterResetClone(&secondCharacter);
    unknown88 = 0;
}
