// Reconstructed from Miami retail assembly.
// Control handler hooks. Declared non-virtual here so this unit emits only
// the selected bodies; the retail methods are virtual. Offsets are observed
// in Miami: target +4, accelerometer flag +8; OnFootControlHandler::exit
// clears the byte at owner+1776 (owner at +4, role inferred).
class LevelObject;
class EvVirtualButton;

class IControlHandler {
public:
    void enter(float);
    void exit();
    bool entering();
    bool exiting();
    void setTarget(LevelObject* target);
};

class DrivingControlHandler {
public:
    void setTarget(LevelObject* target);
    void enableAccelerometer();
    void handleRadioButton(const EvVirtualButton* button);

private:
    const void* vtable;           // +0
    LevelObject* target;          // +4
    bool accelerometerEnabled;    // +8
};

struct OnFootTarget {
    unsigned char unknown0[1776];
    bool flag1776; // +1776, role not established
};

class OnFootControlHandler {
public:
    void exit();
    bool exiting();
    void setTarget(LevelObject* target);

private:
    const void* vtable;     // +0
    OnFootTarget* target;   // +4
};

