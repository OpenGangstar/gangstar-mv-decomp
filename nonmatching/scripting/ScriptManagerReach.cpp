// Miami ScriptManager::reachRunningCommand reconstruction.
// WCH reference: games/gangstar-wch/src/game/scripting/ScriptManager.cpp.
// Miami collects the running scripts into a CustomAlloc array (tagged with
// the source file and line) and advances each one command; the command
// argument is unused.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

class Script {
public:
    int getState() const;
    void nextCommand();
};

class ScriptManager {
public:
    void reachRunningCommand(int command);

private:
    unsigned char unknown000[0x2e8];
    Script** scripts;                       // +0x2e8
    unsigned char unknown2ec[0x2f8 - 0x2ec];
    int scriptCount;                        // +0x2f8
};

void ScriptManager::reachRunningCommand(int command)
{
    Script** running = (Script**)CustomAlloc(scriptCount * sizeof(Script*),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptManager.cpp", 1521, 2);
    int runningCount = 0;
    for (int i = 0; i < scriptCount; ++i) {
        if (scripts[i]->getState() == 2)
            running[runningCount++] = scripts[i];
    }
    for (int i = 0; i < runningCount; ++i)
        running[i]->nextCommand();
    if (running)
        delete[] running;
}
