// Adapted from MIT-licensed WCH menufx.cpp:567, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.
namespace gameswf {

class character;
class weak_proxy;

template <typename T>
struct weak_ptr {
    // The selected function discards any assignment return value.
    void operator=(T* target);

    weak_proxy* proxy;
    T* target;
};

template <typename T>
struct array {
    void reserve(int capacity);

    T* elements;
    int size;
    int capacity;
    unsigned char allocationPolicy;
};

}

class RenderFX {
public:
    gameswf::character* Find(const char* name);

private:
    unsigned char baseStorage[256];
};

class MenuFX : public RenderFX {
public:
    class State;
    void RegisterState(State* state, const char* characterName);

private:
    unsigned char beforeRegisteredStates[4];
    gameswf::array<State*> registeredStates;
};

namespace {

struct StateMethods {
    void* beforeCreate[2];
    void (*create)(MenuFX::State*);
};

struct CharacterView {
    unsigned char beforeVisible[171];
    unsigned char visible;
};

}

class MenuFX::State {
public:
    const StateMethods* methods;
    MenuFX* menu;
    char name[64];
    gameswf::weak_ptr<gameswf::character> firstCharacter;
};

void MenuFX::RegisterState(State* state, const char* characterName)
{
    state->menu = this;

    const int index = registeredStates.size;
    const int newSize = index + 1;
    if (newSize != 0 && newSize > registeredStates.capacity)
        registeredStates.reserve(newSize + (newSize >> 1));

    registeredStates.elements[index] = 0;
    State** elements = registeredStates.elements;
    registeredStates.size = newSize;
    elements[index] = state;

    if (!characterName)
        characterName = state->name;

    gameswf::character* character = Find(characterName);
    state->firstCharacter = character;
    reinterpret_cast<CharacterView*>(character)->visible = 0;
    state->methods->create(state);
}
