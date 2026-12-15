// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/Script.cpp:57. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami clamps a negative index to the first command
// instead of rejecting it.
namespace Structs { struct ScriptCommand; }

class Script {
public:
    Structs::ScriptCommand* peekCommand(int offset) const;

private:
    unsigned char unknown0[4];
    int commandCount;                   // +4
    int commandIndex;                   // +8
    unsigned char unknown12[4];
    Structs::ScriptCommand** commands;  // +16
};

Structs::ScriptCommand* Script::peekCommand(int offset) const
{
    int index = commandIndex + offset;
    if (index < 0)
        index = 0;
    if (index < commandCount)
        return commands[index];
    return 0;
}
