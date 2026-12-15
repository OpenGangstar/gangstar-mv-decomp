// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/ScriptManager.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Offsets are observed in the Miami bodies.
class ASprite;

class ScriptManager {
public:
    void taggedKilled();
    void resume();
    void skipBlockingCommands();
    bool areBlockingCommandsSkipped() const;
    ASprite* getCinematicsHudSprite() const;

private:
    unsigned char unknown0[16];
    int commandCursor;             // +16
    unsigned char unknown20[8];
    ASprite* cinematicsHudSprite;  // +28
    unsigned char unknown32[16];
    bool paused;                   // +48
    unsigned char unknown49[15];
    int taggedRemaining;           // +64
};

void ScriptManager::taggedKilled()
{
    if (taggedRemaining > 0)
        --taggedRemaining;
}

void ScriptManager::resume()
{
    paused = false;
}

void ScriptManager::skipBlockingCommands()
{
    ++commandCursor;
}

bool ScriptManager::areBlockingCommandsSkipped() const
{
    return commandCursor > 0;
}

ASprite* ScriptManager::getCinematicsHudSprite() const
{
    return cinematicsHudSprite;
}
