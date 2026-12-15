// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/TouchScreenBase.cpp:142 and :195. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. The enabled flag at +464 is observed in Miami.
class TouchScreenBase {
public:
    void enable();
    void disable();
    bool isEnabled() const;

private:
    void _trace(const char* message) const;

    unsigned char unknown0[464];
    bool enabled; // +464
};

void TouchScreenBase::_trace(const char*) const
{
}

void TouchScreenBase::enable()
{
    enabled = true;
}

void TouchScreenBase::disable()
{
    enabled = false;
}

bool TouchScreenBase::isEnabled() const
{
    return enabled;
}
