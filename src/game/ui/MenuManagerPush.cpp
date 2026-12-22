// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp (MenuManager::push). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami plays sound 99 (or 97 at depth 0)
// through fireAndForget when the push does not keep the current menu.

extern "C" int strcmp(const char*, const char*);

namespace glitch {
namespace core {
template<class T> class vector3d;
}
}

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class MenuState {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void UpdateLocalization();
};

class MenuFX {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void PushState(const char* name);

    MenuState* GetCurrentState();
};

class MenuManager {
public:
    void push(const char* name, bool keep);
    int getDepth() const;

private:
    unsigned char unknown0[68];
    int mapDepth;
    unsigned char unknown48[180 - 72];
    MenuFX* menuFX;
    int transitionTimer;
    bool transitionPending;
};

static const char menuMapStateName[] = "Map";

void MenuManager::push(const char* name, bool keep)
{
    if (!keep) {
        SoundManager* sound = SoundManager::getInstance();
        int id = 97;
        if (getDepth() > 0)
            id = 99;
        sound->fireAndForget(id, 0, false, 0);
    }
    menuFX->PushState(name);
    transitionPending = false;
    transitionTimer = 0;
    if (strcmp(name, menuMapStateName) == 0)
        mapDepth = getDepth();
    menuFX->GetCurrentState()->UpdateLocalization();
}
