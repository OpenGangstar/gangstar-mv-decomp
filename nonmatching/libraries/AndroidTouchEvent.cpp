// glf framework code, not counted as game code: see README.md.
//
// Reconstructed from Miami retail assembly.
// AndroidAddTouchEvent forwards Java touch actions to the glf touch pad.
// glf::App::Run is compiled as an unselected extra definition only: its
// assert flag precedes isDown in the file's anchored .bss block.

namespace glf {

bool Assert(const char* file, int line, const char* expression, ...);

#define GLF_ASSERT(condition)                                                       \
    do {                                                                            \
        static bool isIgnoreAssert;                                                 \
        if (!isIgnoreAssert && !(condition)) {                                      \
            if (::glf::Assert("..\\..\\..\\lib\\glf\\projects\\msvc/.\\..\\..\\source\\app\\app.cpp", \
                              __LINE__, #condition) == 1)                           \
                isIgnoreAssert = true;                                              \
        }                                                                           \
    } while (0)

struct TouchPad {
    enum Evt {
        EVT_PRESSED,
        EVT_MOVED,
        EVT_2,
        EVT_RELEASED
    };
};

class SpecificGlobals {
public:
    SpecificGlobals();
    virtual ~SpecificGlobals();

    void AddTouchEvent(TouchPad::Evt event, unsigned int id, int count, float x, float y);

    unsigned char unknown004[0xb98 - 4];
};

class Globals : public SpecificGlobals {
public:
    Globals() {}
    virtual void reserved();

    float acceleration[3];   // +0xb98
};

Globals* GetGlobals();
extern Globals* gGlobals;

class App {
public:
    virtual ~App();
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void Update();                  // +0x14

    bool IsRunnable() const;
    void Run();
};

}

void AndroidAddTouchEvent(int action, int x, int y, int id, int count)
{
    static bool isDown;

    switch (action) {
    case 0:
        isDown = false;
        glf::GetGlobals()->AddTouchEvent(glf::TouchPad::EVT_RELEASED, id, count, (float)x, (float)y);
        break;
    case 1:
        isDown = true;
        glf::GetGlobals()->AddTouchEvent(glf::TouchPad::EVT_PRESSED, id, count, (float)x, (float)y);
        break;
    case 2:
        glf::GetGlobals()->AddTouchEvent(glf::TouchPad::EVT_MOVED, id, count, (float)x, (float)y);
        break;
    }
}

namespace glf {

void App::Run()
{
    GLF_ASSERT(IsRunnable());
    Update();
}

}
