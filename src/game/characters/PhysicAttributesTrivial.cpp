// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional.

class PhysicAttributes {
public:
    void StartIntersectionTimer();
    int GetPhysicInfoCount();

private:
    unsigned char unknown0[0x34];
    int physicInfoCount; // +52
};

void PhysicAttributes::StartIntersectionTimer()
{
}

int PhysicAttributes::GetPhysicInfoCount()
{
    return physicInfoCount;
}

class RenderObject {
public:
    void Render() const;
};

void RenderObject::Render() const
{
}
