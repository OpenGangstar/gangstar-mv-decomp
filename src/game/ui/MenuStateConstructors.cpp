// MenuState constructors (Miami retail 0x35cbdc C1, 0x35cc0c C2).
// Class shape adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.h; offsets are from Miami retail assembly.
// WCH original contributions are under the MIT terms in ../rendering/WCH-LICENSE.txt.

namespace gameswf {
template <typename T>
class array {
public:
    array() : m_buffer(0), m_size(0), m_buffer_size(0) {}

private:
    T* m_buffer;
    int m_size;
    int m_buffer_size;
};
}  // namespace gameswf

class MenuWidget;

class MenuFX {
public:
    class State {
    public:
        explicit State(const char* name);
        virtual ~State() {}
        virtual void Create();

    protected:
        unsigned char unobserved4[88];
    };
};

class MenuState : public MenuFX::State {
public:
    explicit MenuState(const char* name);
    virtual void Create();
    virtual ~MenuState();

private:
    gameswf::array<int> widgetIds;  // +92
    bool unknown104;
    int unknown108;
};

MenuState::MenuState(const char* name)
    : MenuFX::State(name), widgetIds(), unknown104(false), unknown108(0)
{
}
