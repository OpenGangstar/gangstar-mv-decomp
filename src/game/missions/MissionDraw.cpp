// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Mission.cpp:344. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view only. Miami draws nothing in the intro state (2),
// uses a zero default alpha in state 3, and shows menu text 0x3053.

namespace glitch {
namespace core {
template<class T> class rect {
public:
    rect(T x, T y, T x2, T y2) : left(x), top(y), right(x2), bottom(y2) {}

    T left, top, right, bottom;
};
}

namespace video {
class SColor {
public:
    SColor(unsigned int a, unsigned int r, unsigned int g, unsigned int b)
    {
        A = a;
        R = r;
        G = g;
        B = b;
    }

    unsigned char R, G, B, A;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& position,
                         const core::rect<int>* clip);
};
}
}

struct MiamiDevice {
    unsigned char unknown0[0x14];
    glitch::video::C2DDriver* driver; // +20
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class MenuManager {
public:
    enum eText { Text11 = 11 };
    static MenuManager* getInstance();
    void setText(eText slot, int id, int* parameters);
};

class IMissionCondition {
public:
    virtual ~IMissionCondition();
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0; // +12
};

class Mission {
public:
    void draw();

private:
    const void* vtable;
    int currentMissionId;
    int unknown8;                        // +8
    int unknown12;                       // +12
    int unknown16;                       // +16
    int currentMessage;
    int lastObjectiveText;
    int state;                           // +28
    unsigned char unknown32[0x58 - 0x20];
    IMissionCondition* conditions[8];    // +88
    int conditionCount;                  // +120
};

void Mission::draw()
{
    Application* app = Application::GetInstance();
    int width, height;
    app->GetScreenDimensions(width, height);
    glitch::video::C2DDriver* driver = app->device->driver;

    switch (state) {
    case 1: {
        int alpha = unknown12 > 0 ? unknown8 * 255 / unknown12 : 255;
        if (unknown16 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
            glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case 3: {
        int alpha = unknown12 > 0 ? unknown8 * 255 / unknown12 : 0;
        if (unknown16 == 1)
            alpha = 255 - alpha;
        driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
            glitch::core::rect<int>(0, 0, width, height), 0);
        break;
    }
    case 2:
        break;
    case 5:
        MenuManager::getInstance()->setText(MenuManager::Text11, 0x3053, 0);
        break;
    default:
        for (int i = 0; i < conditionCount; ++i)
            conditions[i]->draw();
        break;
    }
}
