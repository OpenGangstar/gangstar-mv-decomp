// Reconstructed from Miami retail assembly.
// Application::Init fills the glf creation settings; Application::Update runs
// one frame of the first-frame and reload state handling.

extern "C" {
char* strcpy(char* destination, const char* source);
int sprintf(char* buffer, const char* format, ...);
void appDebugLog(const char* tag, const char* format, ...);
int nativegetDeviceWidth();
}

extern bool gIsVoxLoaded;
extern bool gReload;
extern bool gFirstFrame;

namespace glf {

struct CreationSettings {
    unsigned char unknown00[8];
    int width;                              // +8
    int height;                             // +12
    bool unknown10;                         // +16
    bool unknown11;                         // +17
    bool unknown12;                         // +18
    bool unknown13;                         // +19
    bool unknown14;                         // +20
    bool unknown15;                         // +21
    unsigned char unknown16[32 - 22];
    unsigned char unknown20;                // +32
    unsigned char unknown21;                // +33
    unsigned char unknown22[44 - 34];
    char name[16];                          // +44
};

enum GamepadType {};

class InputManager {
public:
    void EmulateGamepadWin32(GamepadType type);
};

class App {
public:
    InputManager* GetInputMgr();
    void Init(CreationSettings& settings);
};

}

class GSLoading;

class StateMachine {
public:
    template <class T> T* switchState();
};

class CHudManager {
public:
    void disable();

    static CHudManager* s_hudManager;
};

class Application : public glf::App {
public:
    static Application* GetInstance();

    void Init(glf::CreationSettings& settings);
    void Update();
    void PostInit();
    void UpdateAfterMovie();

    static bool s_isInIGP;

    unsigned char unknown00000[0x179dc];
    StateMachine* stateMachine;             // +0x179dc
};

void Application::Init(glf::CreationSettings& settings)
{
    strcpy(settings.name, "gangstar 2");
    settings.unknown10 = true;
    settings.unknown20 = 16;
    settings.unknown21 = 16;
    settings.unknown14 = false;
    settings.unknown13 = false;
    settings.unknown11 = false;
    settings.unknown15 = false;
    settings.width = nativegetDeviceWidth();
    settings.height = 480;

    char* text = new char[200];
    sprintf(text, "Width-of-the-Screen :%d ", settings.width);
    appDebugLog("GameLoft", text);
    delete text;

    GetInputMgr()->EmulateGamepadWin32((glf::GamepadType)5);
    glf::App::Init(settings);
}

void Application::Update()
{
    if (!gIsVoxLoaded)
        gIsVoxLoaded = true;

    if (gReload) {
        GetInstance()->stateMachine->switchState<GSLoading>();
        CHudManager::s_hudManager->disable();
        gReload = false;
        s_isInIGP = false;
        return;
    }

    if (gFirstFrame) {
        PostInit();
        gFirstFrame = false;
    }
    UpdateAfterMovie();
}
