// Reconstructed from Miami retail assembly.
// Frees the physics attributes and destroys the Box2D body with its user data.

class b2Body;

class b2World {
public:
    void DestroyBody(b2Body* body);
};

struct BodyUserData {
    int unknown0;
};

struct MetroBody {
    char unknown0[144];
    BodyUserData* userData; // +144
};

class PhysicAttributes {
public:
    ~PhysicAttributes();

    static b2World* s_world;
};

class Metro {
public:
    void clean();

private:
    char unknown0[24];
    PhysicAttributes* physics; // +24
    char unknown28[16];
    MetroBody* body; // +44
};

void Metro::clean()
{
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (body) {
        delete body->userData;
        PhysicAttributes::s_world->DestroyBody(reinterpret_cast<b2Body*>(body));
        body = 0;
    }
}
