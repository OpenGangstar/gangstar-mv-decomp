// Adapted from MIT-licensed WCH menufx.cpp:538, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.

extern "C" int strcmp(const char* first, const char* second);

class MenuFX {
public:
    class State;
    State* GetState(const char* name);

private:
    struct StateArray {
        State** elements;
        int size;
    };

    unsigned char beforeRegisteredStates[260];
    StateArray registeredStates;
};

class MenuFX::State {
public:
    unsigned char beforeName[8];
    char name[64];
};

MenuFX::State* MenuFX::GetState(const char* name)
{
    for (int index = 0; index < registeredStates.size; ++index) {
        State* state = registeredStates.elements[index];
        if (strcmp(state->name, name) == 0)
            return state;
    }
    return 0;
}
