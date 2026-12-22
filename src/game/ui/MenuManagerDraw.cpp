// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp (MenuManager::draw). Its MIT notice is retained
// in WCH-LICENSE.txt. Miami enables RenderFX text buffering, skips drawing
// while a pending transition flag is set, uses orientation mode 3 and does
// not call glFlush after the map pass.

namespace gameswf {
enum orientation_mode {
    ORIENTATION_0 = 0
};
}

class StateMachine;

class RenderFX {
public:
    void SetTextBufferingEnabled(bool enabled);
    void SetOrientation(gameswf::orientation_mode mode);
    void SetViewport(int x, int y, int width, int height);
    void Render();
};

class MenuState {
public:
    int GetDepth() const;
};

class MenuFX : public RenderFX {
public:
    MenuState* GetState(const char* name);
};

struct ViewportRect {
    int left;
    int top;
    int right;
    int bottom;
};

struct RenderTarget {
    unsigned char unknown0[20];
    ViewportRect viewport;
};

class VideoDriver {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void beginScene2D();
    virtual void endScene2D();

    const ViewportRect& getViewPort() const { return targetsEnd[-1]->viewport; }

private:
    unsigned char unknownFields[204 - 4];
    RenderTarget** targetsEnd;
};

class Device {
public:
    VideoDriver* getVideoDriver() const { return driver; }

private:
    unsigned char unknown0[16];
    VideoDriver* driver;
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() const { return device; }

private:
    unsigned char unknown0[0x179bc];
    Device* device;
};

class Map {
public:
    static Map* getInstance();
    void draw();
};

class MenuManager {
public:
    void draw(const StateMachine* machine);
    int getDepth() const;
    void _drawMap() const;

private:
    unsigned char unknown0[68];
    int inGameMenu;
    unsigned char unknown48[180 - 72];
    MenuFX* menuFX;
    unsigned char unknownb8[188 - 184];
    bool transitionPending;
    unsigned char unknownbd[468 - 189];
    int transitionStep;
    unsigned char unknown1d8[508 - 472];
    int transitionQueue;
};

static const char menuMapStateName[] = "Map";

void MenuManager::draw(const StateMachine*)
{
    if (transitionPending && transitionStep == 0 && transitionQueue == 0)
        return;
    menuFX->SetTextBufferingEnabled(true);
    Application* application = Application::GetInstance();
    if (inGameMenu != 0) {
        application->GetDevice()->getVideoDriver()->beginScene2D();
        Map::getInstance()->draw();
        MenuState* state = menuFX->GetState(menuMapStateName);
        if (getDepth() == state->GetDepth())
            _drawMap();
        application->GetDevice()->getVideoDriver()->endScene2D();
    }
    menuFX->SetOrientation(static_cast<gameswf::orientation_mode>(3));
    const ViewportRect& widthViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int width = widthViewport.right - widthViewport.left;
    const ViewportRect& heightViewport = Application::GetInstance()->GetDevice()->getVideoDriver()->getViewPort();
    const int height = heightViewport.bottom - heightViewport.top;
    menuFX->SetViewport(0, 0, width, height);
    menuFX->Render();
}
