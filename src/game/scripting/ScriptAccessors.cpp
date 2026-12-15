// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/scripting/Script.cpp:65. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. state +24 and parent +28 are observed in Miami.
class Script {
public:
    int getState() const;
    void setParent(Script* script);
    Script* getParent() const;

private:
    unsigned char unknown0[24];
    int state;      // +24
    Script* parent; // +28
};

int Script::getState() const
{
    return state;
}

void Script::setParent(Script* script)
{
    parent = script;
}

Script* Script::getParent() const
{
    return parent;
}
