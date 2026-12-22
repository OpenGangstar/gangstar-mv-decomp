// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; field names are provisional.

class FactionsManager {
public:
    static FactionsManager* getInstance();
    int getReputationLevel(int first, int second);
};

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunk; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class Character {
public:
    virtual void characterKey();
    virtual float getThreatFactor(Character* other);

    bool isInAVehicle() const;
    bool isDown() const;
    bool isKnockedOut() const;
    Character* getTarget() const { return target; }

    unsigned char unknown4[0x598 - 0x4];
    int faction;                    // +0x598
    unsigned char unknown1436[0x64c - 0x59c];
    Character* target;              // +0x64c
};

class PlayerPrimary {
public:
    virtual void primaryKey();
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual float getThreatFactor(Character* other);
};

float Player::getThreatFactor(Character* other)
{
    float factor = !other->isInAVehicle() ? 1.0f : 0.5f;
    if (other->faction == 2)
        return 2.0f;
    if (other == getTarget())
        factor *= 1.5f;
    if (other->getTarget() == this)
        factor *= 1.5f;
    if (other->isDown())
        factor *= 0.25f;
    if (other->isKnockedOut())
        factor *= 0.0f;
    if (other->faction == 1)
        factor *= 0.0f;
    else
        factor *= 1.5f;
    return (float)-FactionsManager::getInstance()->getReputationLevel(faction, other->faction) + factor;
}
