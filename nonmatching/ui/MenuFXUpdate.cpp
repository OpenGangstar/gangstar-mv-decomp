// Adapted from MIT-licensed WCH menufx.cpp:721, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.
namespace gameswf {

class character;

struct weak_proxy {
    int references;
    unsigned char alive;
};

struct smart_ptr_proxy {
    // The native caller ignores any return value from this assignment.
    void operator=(weak_proxy* newProxy);

    weak_proxy* value;
};

void free_internal(void* address, unsigned int size);

}

namespace {

struct WeakCharacterLink {
    gameswf::smart_ptr_proxy proxy;
    gameswf::character* character;

    gameswf::character* get()
    {
        if (character && !proxy.value->alive) {
            gameswf::weak_proxy* expired = proxy.value;
            if (--expired->references == 0)
                gameswf::free_internal(expired, 0);
            proxy.value = 0;
            character = 0;
        }
        return character;
    }

    gameswf::character* getWithProxyAssignment()
    {
        if (character && !proxy.value->alive) {
            proxy = static_cast<gameswf::weak_proxy*>(0);
            character = 0;
        }
        return character;
    }
};

struct CharacterMethods {
    void* beforePlayState[38];
    int (*getPlayState)(const gameswf::character*);
};

struct CharacterView {
    const CharacterMethods* methods;
    unsigned char beforeVisible[167];
    unsigned char visible;
};

struct ControllerView {
    unsigned char beforeFourthCharacter[28];
    gameswf::character* fourthCharacter;
    unsigned char afterFourthCharacter[8];
};

}

class RenderFX {
public:
    void Update(int elapsed, bool render);

protected:
    unsigned char beforeControllers[88];
    ControllerView controllers[4];
    unsigned char afterControllers[8];
};

class MenuFX : public RenderFX {
public:
    class State;
    void Update(int elapsed, bool render);

private:
    struct StateArray {
        State** elements;
        int size;
        int capacity;
    };

    unsigned char beforeRegisteredStates[4];
    StateArray registeredStates;
    unsigned char beforeStateStack[4];
    StateArray stateStack;
};

namespace {

struct StateMethods {
    void* beforeUpdate[8];
    void (*update)(MenuFX::State*, int);
    void* beforeUpdateBackground;
    void (*updateBackground)(MenuFX::State*, int);
};

}

class MenuFX::State {
public:
    const StateMethods* methods;
    unsigned char beforeCharacter[68];
    WeakCharacterLink firstCharacter;
    unsigned char beforeStatus[8];
    int status;
};

void MenuFX::Update(int elapsed, bool render)
{
    RenderFX::Update(elapsed, render);
    if (stateStack.size > 0) {
        State* state = stateStack.elements[stateStack.size - 1];
        state->methods->update(state, elapsed);
    }

    for (int index = stateStack.size - 2; index >= 0; --index) {
        gameswf::character* character = stateStack.elements[index]->firstCharacter.get();
        if (reinterpret_cast<const CharacterView*>(character)->visible) {
            State* state = stateStack.elements[index];
            state->methods->updateBackground(state, elapsed);
        }
    }

    for (int index = 0; index < registeredStates.size; ++index) {
        State* state = registeredStates.elements[index];
        if (state->status != 2)
            continue;

        gameswf::character* character = state->firstCharacter.get();
        if (reinterpret_cast<const CharacterView*>(character)->methods->getPlayState(character) != 1)
            continue;

        character = registeredStates.elements[index]->firstCharacter.getWithProxyAssignment();
        if (!reinterpret_cast<const CharacterView*>(character)->visible ||
            controllers[0].fourthCharacter || controllers[1].fourthCharacter ||
            controllers[2].fourthCharacter || controllers[3].fourthCharacter)
            continue;

        character = registeredStates.elements[index]->firstCharacter.get();
        reinterpret_cast<CharacterView*>(character)->visible = 0;
    }
}
