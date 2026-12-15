// Reconstructed from Miami retail assembly.
// Cash: cash +88, refresh flag +140. VirtualButton: frame +48.

class Cash {
public:
    void addCash(int amount);

private:
    unsigned char unobserved0[88];
    int cash;  // +88
    unsigned char unobserved92[48];
    bool dirty;  // +140
};

void Cash::addCash(int amount)
{
    cash += amount;
    dirty = true;
}

class VirtualButton {
public:
    void setFrame(int frame);

private:
    unsigned char unobserved0[48];
    int frame;  // +48
};

void VirtualButton::setFrame(int value)
{
    frame = value;
}
