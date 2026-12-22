// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Transformation.cpp:128 and Transformation.h.
// MIT notice retained in src/game/world/WCH-LICENSE.txt.
//
// The constructors (C1, C2) and all three destructors (D1, D0, D2) are selected.
// grabSceneNode is declared first, so it is the key function and the vtable is
// emitted by its own unit. The Transformation fields after LevelObject (+0x2c)
// are a zero vector and an identity quaternion, from the retail constructor.

namespace glitch { namespace scene { class ISceneNode; } }

class LevelObject {
public:
    LevelObject();
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();

private:
    unsigned char levelObjectData[40];
};

struct Vector3 {
    float X, Y, Z;
    Vector3() : X(0), Y(0), Z(0) {}
};

struct Quaternion {
    float X, Y, Z, W;
    Quaternion() : X(0), Y(0), Z(0), W(1) {}
};

class Transformation : public LevelObject {
public:
    Transformation();
    // Retail vtable overrides; their implementations remain external here.
    virtual glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual ~Transformation();

private:
    Vector3 position;           // +0x2c
    Quaternion rotation;        // +0x38
};

Transformation::Transformation()
{
}

Transformation::~Transformation()
{
}
