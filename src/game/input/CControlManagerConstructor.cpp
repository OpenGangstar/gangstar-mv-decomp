// Reconstructed from Miami retail assembly.
// The allocation file/line pairs are the retail CustomAlloc arguments.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

static const char kControlManagerFile[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\ControlHandlers\\CControlManager.cpp";

class OnFootControlHandler { public: OnFootControlHandler(); unsigned char storage[16]; };
class DrivingControlHandler { public: DrivingControlHandler(); unsigned char storage[36]; };
class FlyingControlHandler { public: FlyingControlHandler(); unsigned char storage[40]; };
class SniperControlHandler { public: SniperControlHandler(); unsigned char storage[8]; };

class CControlManager {
public:
    CControlManager();
    void init();

private:
    void* m_activeHandler;                  // +0
    OnFootControlHandler* m_onFoot;         // +4
    DrivingControlHandler* m_driving;       // +8
    FlyingControlHandler* m_flying;         // +12
    SniperControlHandler* m_sniper;         // +16
    unsigned char unknown20[4];
    bool m_flag24;                          // +24
    bool m_flag25;                          // +25
    bool m_enabled;                         // +26
    bool m_flag27;                          // +27
    int m_value28;                          // +28
    int m_touchId;                          // +32
    int m_value36;                          // +36
};

CControlManager::CControlManager()
{
    m_activeHandler = 0;
    m_onFoot = 0;
    m_driving = 0;
    m_sniper = 0;
    m_flag24 = false;
    m_flag25 = false;
    m_enabled = true;
    m_flag27 = false;
    m_value28 = 0;
    m_touchId = -1;
    m_value36 = 0;
    m_onFoot = new (kControlManagerFile, 40) OnFootControlHandler();
    m_driving = new (kControlManagerFile, 41) DrivingControlHandler();
    m_flying = new (kControlManagerFile, 42) FlyingControlHandler();
    m_sniper = new (kControlManagerFile, 43) SniperControlHandler();
    init();
}
