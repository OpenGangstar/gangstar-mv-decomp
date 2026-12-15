// Reconstructed from Miami retail assembly.
// WCH ToggleButton::processTouchRelease (src/game/ui/ToggleButton.cpp:62)
// toggles state; Miami forwards to VirtualButton and clears the byte at +97.

class VirtualButton {
public:
    void processTouchRelease();

private:
    unsigned char unobserved0[97];

protected:
    bool unknown97;  // +97
};

class ToggleButton : public VirtualButton {
public:
    void processTouchRelease();
};

void ToggleButton::processTouchRelease()
{
    VirtualButton::processTouchRelease();
    unknown97 = false;
}
