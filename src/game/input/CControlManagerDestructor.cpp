// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/CControlManager.cpp:93. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami owns four control handlers at +4..+16 where
// WCH has three; the fourth handler's role is not established.
class IControlHandler {
public:
    virtual ~IControlHandler();
};

class CControlManager {
public:
    ~CControlManager();

private:
    unsigned char unknown0[4];
    IControlHandler* onFootHandler;  // +4
    IControlHandler* drivingHandler; // +8
    IControlHandler* sniperHandler;  // +12
    IControlHandler* handler16;      // +16
};

CControlManager::~CControlManager()
{
    delete onFootHandler;
    onFootHandler = 0;
    delete drivingHandler;
    drivingHandler = 0;
    delete sniperHandler;
    sniperHandler = 0;
    delete handler16;
    handler16 = 0;
}
