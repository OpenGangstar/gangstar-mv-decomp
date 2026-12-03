// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp, RenderFX.h and src/game/ui/MenuState.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class character;

template <class T>
struct array {
    T* elements;
    int size;
    int capacity;

    void reserve(int newCapacity);

    void resize(int newSize)
    {
        if (newSize != 0 && newSize > capacity)
            reserve(newSize + (newSize >> 1));
        size = newSize;
    }
};
}

// Partial Miami primary base view. No instances are created in this unit.
class RenderFX {
protected:
    struct FlashCharacterRoot {
        unsigned char beforeFlashRoot[16];
        gameswf::character* flashRoot;
    };

    unsigned char beforeRoot[60];
    FlashCharacterRoot* root;

    void SetContext(gameswf::character* character);
};

class MenuFX : public RenderFX {
public:
    class State;
    void PopAll();

private:
    unsigned char beforeStateStack[212];
    gameswf::array<State*> stateStack;
};

class MenuFX::State {
public:
    virtual ~State();
    virtual void Create();
    virtual void Show();
    virtual void Hide();

private:
    friend class MenuFX;

    unsigned char beforeStatus[84];
    int status;
};

void MenuFX::PopAll()
{
    if (stateStack.size > 0) {
        do {
            int index = stateStack.size;
            --index;
            stateStack.elements[index]->Hide();
            index = stateStack.size;
            --index;
            stateStack.elements[index]->status = 2;
            stateStack.resize(stateStack.size - 1);
        } while (stateStack.size > 0);
    }

    SetContext(root->flashRoot);
}
