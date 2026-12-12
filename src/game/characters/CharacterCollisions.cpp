// Adapted from WCH 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:1130 and :1160. Miami partial layouts.
// The halfword widths are observed. Names and signedness follow WCH.
struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2Shape {
    unsigned char unknown00[8];
    b2Shape* next;
    unsigned char unknown0c[0x22 - 0x0c];
    b2FilterData filter;
};

struct b2Body {
    unsigned char unknown00[0x64];
    b2Shape* shapeList;
};

class b2World {
public:
    void Refilter(b2Shape*);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class Character {
public:
    void resetCollisions();
    void removeCollisions();

private:
    unsigned char unknown00[0x4f4];
    b2FilterData collisionFilter;
    unsigned char unknown4fa[0x550 - 0x4fa];
    b2Body* collisionBody;
};

void Character::resetCollisions()
{
    if (collisionBody) {
        for (b2Shape* shape = collisionBody->shapeList; shape; shape = shape->next) {
            shape->filter.categoryBits = collisionFilter.categoryBits;
            shape->filter.maskBits = collisionFilter.maskBits;
            shape->filter.groupIndex = collisionFilter.groupIndex;
            PhysicAttributes::s_world->Refilter(shape);
        }
    }
}

void Character::removeCollisions()
{
    if (collisionBody) {
        for (b2Shape* shape = collisionBody->shapeList; shape; shape = shape->next) {
            if (shape->filter.maskBits) {
                shape->filter.groupIndex = 0;
                shape->filter.categoryBits = 0;
                shape->filter.maskBits = 0;
                PhysicAttributes::s_world->Refilter(shape);
            }
        }
    }
}
