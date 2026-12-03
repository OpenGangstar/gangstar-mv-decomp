// Adapted from MIT-licensed WCH menufx.cpp:762, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984.
// See ../rendering/WCH-LICENSE.txt.

class MenuFX {
public:
    class State;
    bool IsStateInStack(State* state);

private:
    struct StateStack {
        State** elements;
        int size;
    };

    unsigned char beforeStateStack[276];
    StateStack stateStack;
};

bool MenuFX::IsStateInStack(State* state)
{
    for (int index = 0; index < stateStack.size; ++index) {
        if (stateStack.elements[index] == state)
            return true;
    }
    return false;
}
