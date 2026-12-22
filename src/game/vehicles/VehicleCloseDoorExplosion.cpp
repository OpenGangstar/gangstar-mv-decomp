// Reconstructed from Miami retail assembly (Vehicle::closeDoor and
// Vehicle::loadExplosion). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

static const char closeDoorAnimation[] = "car_close_door";

namespace glitch { namespace collada {
class CColladaFactory;

class CAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void* slot17(); // +0x44
};

class CColladaDatabase {
public:
    static CAnimator* constructAnimator(const char* name, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
} }

class Vehicle {
public:
    void closeDoor(bool left);
    void loadExplosion(const char* animation);
    void setDoorAnim(const char* animation, bool left);

    unsigned char unknown0[0x3c4];
    glitch::collada::CAnimator* explosionAnimator; // +0x3c4
    void* explosionAnimation;                       // +0x3c8
    unsigned char unknown3cc[0x3f6 - 0x3cc];
    bool leftDoorClosing;                           // +0x3f6
    bool rightDoorClosing;                          // +0x3f7
};

void Vehicle::closeDoor(bool left)
{
    if (left)
        leftDoorClosing = true;
    else
        rightDoorClosing = true;
    setDoorAnim(closeDoorAnimation, left);
}

void Vehicle::loadExplosion(const char* animation)
{
    explosionAnimator = glitch::collada::CColladaDatabase::constructAnimator(animation, &glitch::collada::CColladaDatabase::DefaultFactory);
    if (explosionAnimator)
        explosionAnimation = explosionAnimator->slot17();
}
