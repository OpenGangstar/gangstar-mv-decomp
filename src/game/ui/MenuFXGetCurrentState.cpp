// Adapted from MIT-licensed WCH menufx.cpp:753, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.

class MenuFX {
public:
    class State;
    State* GetCurrentState();

private:
    struct StateStack {
        State** elements;
        int size;
    };

    unsigned char beforeStateStack[276];
    StateStack stateStack;
};

MenuFX::State* MenuFX::GetCurrentState()
{
    int count = stateStack.size;
    if (count <= 0)
        return 0;
    --count;
    return stateStack.elements[count];
}
