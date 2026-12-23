// Character::cleanPhysic. (Player::justStoleCar and Player::_SetTarget are in Player.cpp.)
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only: no virtual classes are declared, so no vtable is
// emitted; field names are provisional.

class Character;

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

class b2Body {
public:
    void* GetUserData() { return m_userData; }
    void SetUserData(void* data) { m_userData = data; }

private:
    unsigned char unknown0[0x90];
    void* m_userData;               // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    void ResetPlaneGrounds();
    static b2World* s_world;
};

class Character {
public:
    void cleanPhysic();
    void removeCollisions();
    bool isPlayer() const;

private:
    unsigned char unknown0[0x18];
    PhysicAttributes* physics;      // +24
    unsigned char unknown28[0x550 - 0x1c];
    b2Body* body;                   // +0x550
};

void Character::cleanPhysic()
{
    removeCollisions();
    if (physics)
        physics->ResetPlaneGrounds();
    if (!isPlayer()) {
        if (body) {
            Box2DUserInfo* info = (Box2DUserInfo*)body->GetUserData();
            if (info) {
                info->~Box2DUserInfo();
                Box2DUserInfo::Free(info);
                body->SetUserData(0);
            }
            PhysicAttributes::s_world->DestroyBody(body);
            body = 0;
        }
        if (physics) {
            delete physics;
            physics = 0;
        }
    }
}
