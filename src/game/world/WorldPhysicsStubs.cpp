// Reconstructed from Miami retail assembly.
// Small Box2D listener, collision-helper and broad-phase members whose
// Miami bodies are constants or empty. Classes are partial views; the
// virtual dispatch of the listener and helper methods is not modelled here.

struct b2ContactResult;
struct b2Joint;
struct b2Shape;

class ContactListener {
public:
    void Result(const b2ContactResult* result);
};

class DestructionListener {
public:
    void SayGoodbye(b2Joint* joint);
};

namespace CollisionHelpers {
class Base2D {
public:
    int getType();
};
class Circle2D {
public:
    int getType();
};
class Segment2D {
public:
    int getType();
};
class Capsule2D {
public:
    int getType();
};
} // namespace CollisionHelpers

class CappingCollisionManager {
public:
    bool shouldCollide(b2Shape* first, b2Shape* second);
};

class ManagedBroadPhasePair {
public:
    ~ManagedBroadPhasePair();
};

void ContactListener::Result(const b2ContactResult*) {}

void DestructionListener::SayGoodbye(b2Joint*) {}

int CollisionHelpers::Base2D::getType() { return 0; }
int CollisionHelpers::Circle2D::getType() { return 1; }
int CollisionHelpers::Segment2D::getType() { return 2; }
int CollisionHelpers::Capsule2D::getType() { return 3; }

bool CappingCollisionManager::shouldCollide(b2Shape*, b2Shape*)
{
    return true;
}

ManagedBroadPhasePair::~ManagedBroadPhasePair() {}
