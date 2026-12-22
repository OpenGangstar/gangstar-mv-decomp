// CHudManager constructors and destructors.
// Class shape adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.h and src/game/core/FrameInterfaces.h.
// See src/game/world/WCH-LICENSE.txt.
// Miami's destructor only releases the buffer owned at +212; the HUD
// objects are destroyed elsewhere. The constructor allocates the five HUD
// modes through the game allocator with the retail source location.

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);
void CustomFree(void* pointer, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define HUD_MANAGER_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\CHudManager.cpp"

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class CHudManager;

class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
};

class CWalkingHud : public IHud {
public:
    explicit CWalkingHud(CHudManager* manager);
    virtual void show();
    virtual void hide();
private:
    unsigned char storage[20];
};

class CDrivingHud : public IHud {
public:
    explicit CDrivingHud(CHudManager* manager);
    virtual void show();
    virtual void hide();
private:
    unsigned char storage[20];
};

class CFlyingHud : public IHud {
public:
    explicit CFlyingHud(CHudManager* manager);
    virtual void show();
    virtual void hide();
private:
    unsigned char storage[20];
};

class CSniperHud : public IHud {
public:
    explicit CSniperHud(CHudManager* manager);
    virtual void show();
    virtual void hide();
private:
    unsigned char storage[20];
};

class CCameraHud : public IHud {
public:
    explicit CCameraHud(CHudManager* manager);
    virtual void show();
    virtual void hide();
private:
    unsigned char storage[20];
};

// Heap buffer released through the game allocator.
struct HudBuffer {
    HudBuffer() : data(0) {}
    ~HudBuffer()
    {
        if (data)
            CustomFree(data, 0);
    }
    void* data;
};

class CHudManager : public IUpdatable {
public:
    CHudManager();
    virtual void update(double elapsed);
    virtual ~CHudManager();
private:
    IHud* activeHud;            // +4
    IHud* walkingHud;           // +8
    IHud* drivingHud;           // +12
    IHud* flyingHud;            // +16
    IHud* sniperHud;            // +20
    IHud* cameraHud;            // +24
    unsigned int elementsLow;   // +28
    unsigned int elementsHigh;  // +32
    unsigned char unknown36[176];
    HudBuffer buffer;           // +212
    int unknown216;
    int unknown220;
    int unknown224;
    int unknown228;
    bool unknown232;
};

CHudManager::CHudManager()
    : activeHud(0),
      walkingHud(new (HUD_MANAGER_SOURCE, 61, 1) CWalkingHud(this)),
      drivingHud(new (HUD_MANAGER_SOURCE, 62, 1) CDrivingHud(this)),
      flyingHud(new (HUD_MANAGER_SOURCE, 63, 1) CFlyingHud(this)),
      sniperHud(new (HUD_MANAGER_SOURCE, 64, 1) CSniperHud(this)),
      cameraHud(new (HUD_MANAGER_SOURCE, 65, 1) CCameraHud(this)),
      elementsLow(0x800000), elementsHigh(0xc004),
      unknown216(0), unknown220(0), unknown224(0), unknown228(0), unknown232(false)
{
}

CHudManager::~CHudManager()
{
}
