// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional. The
// placeholder virtuals only position getBody (+124) and getVehicle (+268).

extern "C" float sqrtf(float value);

struct b2Vec2 {
    float x, y;
};

class b2Body {
public:
    unsigned char unknown0[0x40];
    b2Vec2 linearVelocity; // +64
};

class LevelObject {
public:
    virtual void unknown0();
    virtual void unknown4();
    virtual void unknown8();
    virtual void unknown12();
    virtual void unknown16();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown32();
    virtual void unknown36();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void unknown52();
    virtual void unknown56();
    virtual void unknown60();
    virtual void unknown64();
    virtual void unknown68();
    virtual void unknown72();
    virtual void unknown76();
    virtual void unknown80();
    virtual void unknown84();
    virtual void unknown88();
    virtual void unknown92();
    virtual void unknown96();
    virtual void unknown100();
    virtual void unknown104();
    virtual void unknown108();
    virtual void unknown112();
    virtual void unknown116();
    virtual void unknown120();
    virtual b2Body* getBody(); // +124
    virtual void unknown128();
    virtual void unknown132();
    virtual void unknown136();
    virtual void unknown140();
    virtual void unknown144();
    virtual void unknown148();
    virtual void unknown152();
    virtual void unknown156();
    virtual void unknown160();
    virtual void unknown164();
    virtual void unknown168();
    virtual void unknown172();
    virtual void unknown176();
    virtual void unknown180();
    virtual void unknown184();
    virtual void unknown188();
    virtual void unknown192();
    virtual void unknown196();
    virtual void unknown200();
    virtual void unknown204();
    virtual void unknown208();
    virtual void unknown212();
    virtual void unknown216();
    virtual void unknown220();
    virtual void unknown224();
    virtual void unknown228();
    virtual void unknown232();
    virtual void unknown236();
    virtual void unknown240();
    virtual void unknown244();
    virtual void unknown248();
    virtual void unknown252();
    virtual void unknown256();
    virtual void unknown260();
    virtual void unknown264();
    virtual LevelObject* getVehicle(); // +268
};

class Character : public LevelObject {
public:
    void filterSpeed(int elapsed);
    bool isInAVehicle() const;

private:
    unsigned char unknown4[0x44c - 0x4];
    float filteredSpeed; // +1100
};

void Character::filterSpeed(int)
{
    LevelObject* object = this;
    if (isInAVehicle())
        object = getVehicle();
    b2Body* body = object->getBody();
    float x = body->linearVelocity.x;
    float y = body->linearVelocity.y;
    float speed = sqrtf(x * x + y * y) / 1000.0f * 3600.0f;
    filteredSpeed = speed * 0.0100000007f + filteredSpeed * 0.99f;
}
