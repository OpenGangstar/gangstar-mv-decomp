// Reconstructed from Miami retail assembly.
// Cash: cash +88, refresh flag +140. VirtualButton::setFrame moved to the
// VirtualButton.cpp TU unit.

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
