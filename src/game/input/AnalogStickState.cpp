// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/input/AnalogStick.cpp and AnalogStick.h.
// MIT notice retained in ../rendering/WCH-LICENSE.txt.
// Miami partial storage view: observed members only; inheritance unmodelled.
class AnalogStick {
public:
    enum Mode { Mode0, Mode1, Mode2, ModeForceWidth = 0x7fffffff };
    void switchMode(Mode value);
    void reset();

private:
    unsigned char unobserved0[12];
    unsigned int flags;
    unsigned char unobserved16[80];
    float displacement;
    bool releasedHorizontal, releasedVertical;
    unsigned char unobserved102[2];
    float displacementX;
    float displacementY;
    float magnitude;
    float drawOriginX, drawOriginY, drawPositionX, drawPositionY;
    Mode mode;
};

void AnalogStick::switchMode(Mode value)
{
    mode = value;
}

void AnalogStick::reset()
{
    flags &= ~2u;
    displacement = 0.0f;
    displacementX = 0.0f;
    displacementY = 0.0f;
    magnitude = 0.0f;
}
