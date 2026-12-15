// Reconstructed from Miami retail assembly. WCH (gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/scripting/ScriptManager.cpp)
// tests opcodes 64 and 105 on a plain command record; Miami asks the command
// object for its type through a virtual call and tests 142 and 143.

class LevelObject;
class ScriptCommandBase;

struct ScriptCommandBaseMethods {
    void (*unknown0[7])();
    int (*getType)(const ScriptCommandBase*); // +28
};

class ScriptCommandBase {
public:
    int getType() const { return methods->getType(this); }

    const ScriptCommandBaseMethods* methods;
};

class Script {
public:
    enum State {
        State2 = 2
    };

    int getState() const;
    ScriptCommandBase* peekCommand(int offset) const;
    LevelObject* getSource() const { return source; }

private:
    unsigned char unobserved00[0x14];
    LevelObject* source; // +0x14
};

class ScriptManager {
public:
    LevelObject* getFirstAvailableCheckpoint() const;

private:
    unsigned char unobserved000[0x2e8];
    Script** scripts;                     // +0x2e8
    unsigned char unobserved2ec[0x2f8 - 0x2ec];
    int scriptCount;                      // +0x2f8
};

LevelObject* ScriptManager::getFirstAvailableCheckpoint() const
{
    for (int i = 0; i < scriptCount; ++i) {
        Script* script = scripts[i];
        if (script->getState() != Script::State2)
            continue;
        // Retail tests the second type even when the command is null.
        ScriptCommandBase* command = script->peekCommand(0);
        if ((command && command->getType() == 142) || command->getType() == 143)
            return script->getSource();
    }
    return 0;
}
