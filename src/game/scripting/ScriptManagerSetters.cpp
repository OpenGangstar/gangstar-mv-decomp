// Reconstructed from Miami retail assembly.
// Partial Miami ABI view; offsets are observed in the setter bodies.
class IScriptCommand;
class Script;
class Vehicle;

struct ECinematics_hud {
    // The ARM EABI toolchain uses short enums; the stores are word-sized.
    enum EAnim { AnimNone, AnimForceWord = 0x7fffffff };
};

class ScriptManager {
public:
    void setAnimBarsDown(ECinematics_hud::EAnim anim);
    void setAnimBarsUp(ECinematics_hud::EAnim anim);
    void setCurrentDialog(IScriptCommand* dialog);
    void setCanSkipDialog(bool canSkip);
    void setSaveOnScriptEnd(const Script* script);
    void setLockedVehicle(Vehicle* vehicle);
    void disable();

private:
    unsigned char unknown0[56];
    ECinematics_hud::EAnim animBarsUp;   // +56
    ECinematics_hud::EAnim animBarsDown; // +60
    unsigned char unknown64[728];
    IScriptCommand* currentDialog;       // +792
    bool canSkipDialog;                  // +796
    const Script* saveOnScriptEnd;       // +800
    unsigned char unknown804[4];
    Vehicle* lockedVehicle;              // +808
    bool lockedVehicleFlag;              // +812, role not established
};

void ScriptManager::setAnimBarsDown(ECinematics_hud::EAnim anim)
{
    animBarsDown = anim;
}

void ScriptManager::setAnimBarsUp(ECinematics_hud::EAnim anim)
{
    animBarsUp = anim;
}

void ScriptManager::setCurrentDialog(IScriptCommand* dialog)
{
    currentDialog = dialog;
}

void ScriptManager::setCanSkipDialog(bool canSkip)
{
    canSkipDialog = canSkip;
}

void ScriptManager::setSaveOnScriptEnd(const Script* script)
{
    saveOnScriptEnd = script;
}

void ScriptManager::setLockedVehicle(Vehicle* vehicle)
{
    lockedVehicle = vehicle;
    lockedVehicleFlag = false;
}

void ScriptManager::disable()
{
}
