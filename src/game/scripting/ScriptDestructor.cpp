// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/Script.cpp:216. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami deletes each command directly (no
// ScriptManager::cleanCommand call) and clears the command array pointer.
namespace Structs { struct ScriptCommand {}; }

class Script {
public:
    ~Script();

private:
    unsigned char unknown0[4];
    int commandCount;                   // +4
    unsigned char unknown8[8];
    Structs::ScriptCommand** commands;  // +16
};

Script::~Script()
{
    if (commands) {
        for (int i = 0; i < commandCount; ++i)
            delete commands[i];
        delete[] commands;
        commands = 0;
    }
}
