// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:567, 697, 721 and 2160, with the State
// declaration from src/game/ui/MenuState.h:56. See
// src/game/rendering/WCH-LICENSE.txt.
//
// Miami's gameswf keeps state characters in weak pointers. Their accessor
// is inlined here: a pointer whose proxy reports a dead object releases the
// proxy reference and reads back as null.

namespace gameswf {

void free_internal(void* pointer, unsigned int size);

struct weak_proxy {
    int refCount;  // 0
    bool alive;    // 4

    static void operator delete(void* pointer) { free_internal(pointer, 0); }

    bool isAlive() const { return alive; }
    void addRef() { refCount++; }
    void dropRef()
    {
        refCount--;
        if (refCount == 0)
            delete this;
    }
};

class smart_ptr_proxy {
public:
    // Inline assignment (set_ref); retail also emits an out-of-line copy.
    void operator=(weak_proxy* proxy)
    {
        if (proxy != pointer) {
            if (pointer)
                pointer->dropRef();
            pointer = proxy;
            if (pointer)
                pointer->addRef();
        }
    }

    weak_proxy* get() const { return pointer; }

private:
    weak_proxy* pointer;
};

}  // namespace gameswf

// The out-of-line retail copy of smart_ptr_proxy::operator=.
extern "C" void _ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE(
    gameswf::smart_ptr_proxy* target, gameswf::weak_proxy* proxy);

namespace gameswf {

template <class T>
class weak_ptr {
public:
    weak_ptr& operator=(T* object);

    void checkProxy()
    {
        if (pointer) {
            if (proxy.get()->isAlive() == false) {
                proxy = 0;
                pointer = 0;
            }
        }
    }

    T* get()
    {
        checkProxy();
        return pointer;
    }

    // Same check through the out-of-line proxy assignment.
    T* getReset()
    {
        if (pointer) {
            if (proxy.get()->isAlive() == false) {
                _ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE(&proxy, 0);
                pointer = 0;
            }
        }
        return pointer;
    }

private:
    smart_ptr_proxy proxy;  // 0
    T* pointer;             // 4
};

class character {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual int get_play_state();  // slot 38

    unsigned char unknown4[56];
    weak_ptr<character> parent;  // 60
    unsigned char unknown68[103];
    bool visible;                // 171
};

template <class T>
struct array {
    T* elements;
    int size;
    int capacity;

    void reserve(int newCapacity);

    void resize(int newSize)
    {
        int oldSize = size;
        for (int index = newSize; index < oldSize; ++index)
            elements[index].~T();
        if (newSize != 0 && newSize > capacity)
            reserve(newSize + (newSize >> 1));
        for (int index = oldSize; index < newSize; ++index)
            elements[index] = T();
        size = newSize;
    }

    void push_back(const T& value)
    {
        int index = size;
        resize(index + 1);
        elements[index] = value;
    }
};

}  // namespace gameswf

class RenderFX {
public:
    virtual ~RenderFX();
    virtual void Unload();
    virtual void Update(int elapsed, bool render);

    gameswf::character* Find(const char* name);

    // Ten-word controller records; only the reset entry point is used here.
    struct Controller {
        void Reset();

        unsigned char unknown0[28];
        gameswf::character* hover;  // 28
        unsigned char unknown32[8];
    };

protected:
    unsigned char unknown4[84];
    Controller controllers[4];  // 88
    unsigned char unknown248[12];
};

class MenuFX : public RenderFX {
public:
    class State;

    void RegisterState(State* state, const char* characterName);
    void Unload();
    void Update(int elapsed, bool render);
    State* GetStateHandler(gameswf::character* character);
    State* GetCurrentState();

private:
    gameswf::array<State*> registeredStates;  // 260
    unsigned char unknown272[4];
    gameswf::array<State*> stateStack;        // 276
};

class MenuFX::State {
public:
    virtual ~State();
    virtual void Create();                       // 8
    virtual void Show();
    virtual void Hide();
    virtual void GotFocus();
    virtual void LostFocus();
    virtual void Update();
    virtual void Update(int elapsed);            // 32
    virtual void OnEvent();
    virtual void UpdateInBackground(int elapsed);  // 40

private:
    friend class MenuFX;

    MenuFX* menu;                                 // 4
    char name[64];                                // 8
    gameswf::weak_ptr<gameswf::character> firstCharacter;  // 72
    gameswf::weak_ptr<gameswf::character> secondCharacter; // 80
    int status;                                   // 88
};

namespace {

inline bool isCharacterVisible(gameswf::character* character)
{
    return character->visible;
}

inline void setCharacterVisible(gameswf::character* character, bool visible)
{
    character->visible = visible;
}

}  // namespace

void MenuFX::Unload()
{
    RenderFX::Unload();
    controllers[0].Reset();
    controllers[1].Reset();
    controllers[2].Reset();
    controllers[3].Reset();
    registeredStates.resize(0);
    stateStack.resize(0);
}

void MenuFX::Update(int elapsed, bool render)
{
    RenderFX::Update(elapsed, render);
    if (stateStack.size > 0)
        stateStack.elements[stateStack.size - 1]->Update(elapsed);

    for (int index = stateStack.size - 2; index >= 0; --index) {
        if (isCharacterVisible(stateStack.elements[index]->firstCharacter.get()))
            stateStack.elements[index]->UpdateInBackground(elapsed);
    }

    for (int index = 0; index < registeredStates.size; ++index) {
        State* state = registeredStates.elements[index];
        if (state->status != 2 || state->firstCharacter.get()->get_play_state() != 1)
            continue;
        if (!isCharacterVisible(registeredStates.elements[index]->firstCharacter.getReset()))
            continue;
        if (controllers[0].hover || controllers[1].hover || controllers[2].hover
            || controllers[3].hover)
            continue;
        setCharacterVisible(registeredStates.elements[index]->firstCharacter.get(), false);
    }
}

MenuFX::State* MenuFX::GetStateHandler(gameswf::character* character)
{
    for (int index = stateStack.size - 1; index >= 0; --index) {
        gameswf::character* current = character;
        while (current) {
            if (stateStack.elements[index]->firstCharacter.get() == current)
                return stateStack.elements[index];
            current = current->parent.get();
        }
    }
    return GetCurrentState();
}

void MenuFX::RegisterState(State* state, const char* characterName)
{
    state->menu = this;
    registeredStates.push_back(state);
    if (!characterName)
        characterName = state->name;
    gameswf::character* character = Find(characterName);
    state->firstCharacter = character;
    setCharacterVisible(character, false);
    state->Create();
}
