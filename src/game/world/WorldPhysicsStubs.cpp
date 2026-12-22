// Reconstructed from Miami retail assembly.
// Small collision-helper members whose Miami bodies are constants. Classes
// are partial views; the virtual dispatch of the helper methods is not
// modelled here. The PhysicAttributes.cpp members moved to that TU's unit.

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

int CollisionHelpers::Base2D::getType() { return 0; }
int CollisionHelpers::Circle2D::getType() { return 1; }
int CollisionHelpers::Segment2D::getType() { return 2; }
int CollisionHelpers::Capsule2D::getType() { return 3; }

