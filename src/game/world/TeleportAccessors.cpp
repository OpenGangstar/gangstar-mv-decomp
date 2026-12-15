// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: flags halfword +4 (bit 0 unlocked), triggered byte +96.

class Teleport {
public:
    bool unlocked() const;
    bool triggered() const;
    int getId();
    void trigger(bool value);

private:
    unsigned char unknown0[4];
    unsigned short flags; // +4
    unsigned char unknown6[90];
    bool isTriggered;     // +96
};

bool Teleport::unlocked() const
{
    return flags & 1;
}

bool Teleport::triggered() const
{
    return isTriggered;
}

int Teleport::getId()
{
    return 0;
}

void Teleport::trigger(bool) {}
