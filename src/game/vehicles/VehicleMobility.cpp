// Reconstructed from Miami retail assembly.
// WCH reference: gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (immobilize, mobilize, showWheels, hideWheels).
// See src/game/world/WCH-LICENSE.txt. Miami differs from WCH: it saves one
// b2MassData and only touches the main collision body.
// Partial Miami ABI view; offsets come from the retail loads and stores.

struct b2Vec2 {
    float x;
    float y;
};

struct b2MassData {
    float mass;    // +0
    b2Vec2 center; // +4
    float I;       // +12
};

class b2Body {
public:
    void SetMass(const b2MassData* massData);

    unsigned char unknown[0x7c];
    float m_I; // +0x7c, name inferred from b2MassData use
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool areBlockingCommandsSkipped() const;
};

namespace glitch { namespace scene { class ISceneNode; } }

class GS3DStuff {
public:
    static void SetVisibility(glitch::scene::ISceneNode* node, bool visible);
};

// 72-byte wheel record; only the scene node is observed here.
struct VehicleWheel {
    glitch::scene::ISceneNode* node;
    unsigned char unknown[72 - 4];
};

class Vehicle {
public:
    void immobilize();
    void mobilize();
    void showWheels();
    void hideWheels();

    // Slot 41 (+0xa4). Moto::Stop overrides and calls Vehicle::Stop.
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
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void Stop();

private:
    unsigned char unknown04[0x84 - 4];
    int wheelCount;                  // +0x84
    VehicleWheel* wheels;            // +0x88
    unsigned char unknown8c[0x250 - 0x8c];
    b2Body* collisionBody;           // +0x250
    b2MassData savedMass;            // +0x254
    unsigned char unknown264[0x3fb - 0x264];
    bool immobilized;                // +0x3fb
};

void Vehicle::immobilize()
{
    if (immobilized)
        return;
    if (!ScriptManager::getInstance()->areBlockingCommandsSkipped()) {
        b2MassData massData;
        massData.center.x = 0.0f;
        massData.center.y = 0.0f;
        massData.mass = 8388608.0f;
        b2Body* body = collisionBody;
        if (body) {
            massData.I = massData.mass / savedMass.mass * body->m_I;
            body->SetMass(&massData);
        }
        immobilized = true;
    }
    Stop();
}

void Vehicle::mobilize()
{
    if (immobilized) {
        collisionBody->SetMass(&savedMass);
        immobilized = false;
        Stop();
    }
}

void Vehicle::showWheels()
{
    for (int i = 0; i < wheelCount; i++)
        GS3DStuff::SetVisibility(wheels[i].node, true);
}

void Vehicle::hideWheels()
{
    for (int i = 0; i < wheelCount; i++)
        GS3DStuff::SetVisibility(wheels[i].node, false);
}
