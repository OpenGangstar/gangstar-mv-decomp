// Reconstructed from Miami retail assembly.
// Partial Miami ABI views; CoverObject::slot1 is an undefined key function
// so the vtable stays external.

class b2Body;

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class LevelObject {
public:
    virtual ~LevelObject();

private:
    char unknown4[40];
};

class CoverObject : public LevelObject {
public:
    virtual void slot1();
    virtual ~CoverObject();

private:
    b2Body* body; // +44
};

CoverObject::~CoverObject()
{
    PhysicAttributes::s_world->DestroyBody(body);
    body = 0;
}
