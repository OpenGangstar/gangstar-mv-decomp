// Reconstructed from Miami retail assembly (Ghidra decompile of
// Molotov::setLauncher). PhysicAttributes::SetPhysicInfo is at 0x2ad4c0.

class PhysicAttributes {
public:
    void SetPhysicInfo(const PhysicAttributes& source, int sourceIndex, int targetIndex);
};

class Character {
public:
    unsigned char unknown00[0x18];
    PhysicAttributes* physics;  // +0x18
};

class Molotov {
public:
    void setLauncher(Character* character);

private:
    unsigned char unknown00[0x18];
    PhysicAttributes* physics;  // +0x18
    unsigned char unknown1c[0x34 - 0x1c];
    Character* launcher;        // +0x34
};

void Molotov::setLauncher(Character* character)
{
    launcher = character;
    physics->SetPhysicInfo(*character->physics, 0, 0);
}
