// Adapted from MIT-licensed WCH menufx.cpp:2160, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.
namespace gameswf {

class character;
void free_internal(void* address, unsigned int size);

}

namespace {

struct WeakProxy {
    int references;
    unsigned char alive;
};

struct WeakCharacterLink {
    mutable WeakProxy* proxy;
    mutable gameswf::character* target;

    gameswf::character* get() const
    {
        if (target && !proxy->alive) {
            WeakProxy* expired = proxy;
            if (--expired->references == 0)
                gameswf::free_internal(expired, 0);
            proxy = 0;
            target = 0;
        }
        return target;
    }
};

struct CharacterParentView {
    unsigned char beforeParent[60];
    WeakCharacterLink parent;
};

}

class MenuFX {
public:
    class State;

    State* GetStateHandler(gameswf::character* character);
    State* GetCurrentState();

private:
    unsigned char beforeStateStack[276];
    State** states;
    int stateCount;
};

class MenuFX::State {
public:
    gameswf::character* getCharacter() const { return character.get(); }

private:
    unsigned char beforeCharacter[72];
    WeakCharacterLink character;
};

MenuFX::State* MenuFX::GetStateHandler(gameswf::character* character)
{
    for (int index = stateCount - 1; index >= 0; --index) {
        gameswf::character* current = character;
        while (current) {
            if (states[index]->getCharacter() == current)
                return states[index];
            current = reinterpret_cast<CharacterParentView*>(current)->parent.get();
        }
    }
    return GetCurrentState();
}
