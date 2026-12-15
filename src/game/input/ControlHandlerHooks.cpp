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

void IControlHandler::enter(float)
{
}

void IControlHandler::exit()
{
}

bool IControlHandler::entering()
{
    return true;
}

bool IControlHandler::exiting()
{
    return true;
}

void IControlHandler::setTarget(LevelObject*)
{
}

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

void DrivingControlHandler::setTarget(LevelObject* value)
{
    target = value;
}

void DrivingControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void DrivingControlHandler::handleRadioButton(const EvVirtualButton*)
{
}

class FlyingControlHandler {
public:
    void exit();
    void setTarget(LevelObject* target);
    void enableAccelerometer();
    void handleRadioButton(const EvVirtualButton* button);

private:
    const void* vtable;           // +0
    LevelObject* target;          // +4
    bool accelerometerEnabled;    // +8
};

void FlyingControlHandler::exit()
{
}

void FlyingControlHandler::setTarget(LevelObject* value)
{
    target = value;
}

void FlyingControlHandler::enableAccelerometer()
{
    accelerometerEnabled = true;
}

void FlyingControlHandler::handleRadioButton(const EvVirtualButton*)
{
}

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

void OnFootControlHandler::exit()
{
    target->flag1776 = false;
}

bool OnFootControlHandler::exiting()
{
    return true;
}

void OnFootControlHandler::setTarget(LevelObject* value)
{
    target = reinterpret_cast<OnFootTarget*>(value);
}

class SniperControlHandler {
public:
    bool exiting();
    void setTarget(LevelObject* target);
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);

private:
    const void* vtable;     // +0
    LevelObject* target;    // +4
};

bool SniperControlHandler::exiting()
{
    return true;
}

void SniperControlHandler::setTarget(LevelObject* value)
{
    target = value;
}

void SniperControlHandler::handleSwitchWeaponButton(const EvVirtualButton*, int)
{
}
