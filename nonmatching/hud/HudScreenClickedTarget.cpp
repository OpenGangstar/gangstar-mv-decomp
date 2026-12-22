// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/CameraManager.cpp:351 (CameraManager::getClickedTarget).
// License in ../rendering/WCH-LICENSE.txt.
// Miami moved the picking into HudScreen. Changes from WCH: the primary
// object type is 8 (characters), characters in a vehicle are skipped,
// vehicles use the transformed bounding box, the padding is doubled by
// Player flag 0x588 bit 0, and the padded box is tested with
// aabbox3d::intersectsWithSegment. The glitch math types declare copy
// constructors to match the by-reference passing seen in retail.

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d& other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(const T v) const { return vector3d(X * v, Y * v, Z * v); }
    vector3d operator/(const T v) const
    {
        T i = (T)1.0 / v;
        return vector3d(X * i, Y * i, Z * i);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
    vector3d& normalize();

    T X;
    T Y;
    T Z;
};

template <class T>
class line3d {
public:
    line3d(const line3d& other) : start(other.start), end(other.end) {}

    vector3d<T> start;
    vector3d<T> end;
};

template <class T>
class aabbox3d {
public:
    aabbox3d() {}
    aabbox3d(const vector3d<T>& minimum, const vector3d<T>& maximum) : MinEdge(minimum), MaxEdge(maximum) {}
    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) / 2; }
    bool intersectsWithSegment(const line3d<T>& segment, T& nearDistance, T& farDistance) const;

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
} // namespace core
} // namespace glitch

class MeshNode {
public:
    virtual void slot0();
    virtual void slot4();
    virtual void slot8();
    virtual void slot12();
    virtual void slot16();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot32();
    virtual void slot36();
    virtual void slot40();
    virtual void slot44();
    virtual const glitch::core::aabbox3d<float>& getBoundingBox();             // +48
    virtual const glitch::core::aabbox3d<float>& getTransformedBoundingBox();  // +52
};

struct SceneNode {
    unsigned char unobserved0[284];
    unsigned int flags;  // +284; bit 0 = visible
    bool isVisible() const { return flags & 1; }
};

// LevelObject virtual slots: +92 GetPosition, +136 isDead, +152 getSkinMesh.
class LevelObject {
public:
    virtual void slot0();
    virtual void slot4();
    virtual void slot8();
    virtual void slot12();
    virtual void slot16();
    virtual void slot20();
    virtual void slot24();
    virtual void slot28();
    virtual void slot32();
    virtual void slot36();
    virtual void slot40();
    virtual void slot44();
    virtual void slot48();
    virtual void slot52();
    virtual void slot56();
    virtual void slot60();
    virtual void slot64();
    virtual void slot68();
    virtual void slot72();
    virtual void slot76();
    virtual void slot80();
    virtual void slot84();
    virtual void slot88();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void slot96();
    virtual void slot100();
    virtual void slot104();
    virtual void slot108();
    virtual void slot112();
    virtual void slot116();
    virtual void slot120();
    virtual void slot124();
    virtual void slot128();
    virtual void slot132();
    virtual bool isDead() const;
    virtual void slot140();
    virtual void slot144();
    virtual void slot148();
    virtual MeshNode* getSkinMesh();

    bool isEnabled() const;
    bool isVisibleOnScreen();
    int getObjectType() const { return type; }

    static signed char s_type[];

    unsigned short flags;      // +4
    unsigned char unobserved6[6];
    LevelObject* next;         // +12
    SceneNode* sceneNode;      // +16
    unsigned char unobserved20[16];
    unsigned char type;        // +36
};

class Character : public LevelObject {
public:
    bool isInAVehicle() const;
};

class Player {
public:
    static Player* s_player;
    unsigned char unobserved0[1416];
    unsigned int flags;  // +1416
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    LevelObject* GetFirst(int list);
    static bool isVehicle(const LevelObject* object);
};

class HudScreen {
public:
    LevelObject* getClickedTarget(glitch::core::line3d<float> ray, bool primary) const;
};

namespace {
// Padded bounding-box test of one candidate's mesh against the ray.
inline bool clickTest(MeshNode* mesh, bool transformed, float padding, const glitch::core::line3d<float>& ray)
{
    using glitch::core::aabbox3d;
    using glitch::core::vector3d;
    aabbox3d<float> box;
    vector3d<float> minEdge;
    float maxX, maxY, maxZ;
    if (transformed) {
        const aabbox3d<float>& source = mesh->getTransformedBoundingBox();
        minEdge.X = source.MinEdge.X;
        minEdge.Y = source.MinEdge.Y;
        minEdge.Z = source.MinEdge.Z;
        maxX = source.MaxEdge.X;
        maxY = source.MaxEdge.Y;
        maxZ = source.MaxEdge.Z;
    } else {
        const aabbox3d<float>& source = mesh->getBoundingBox();
        minEdge.X = source.MinEdge.X;
        minEdge.Y = source.MinEdge.Y;
        minEdge.Z = source.MinEdge.Z;
        maxX = source.MaxEdge.X;
        maxY = source.MaxEdge.Y;
        maxZ = source.MaxEdge.Z;
    }
    box = aabbox3d<float>(vector3d<float>(minEdge.X, minEdge.Y, minEdge.Z), vector3d<float>(maxX, maxY, maxZ));
    const vector3d<float> center = box.getCenter();
    vector3d<float> lower = box.MinEdge - center;
    const vector3d<float> minimum = box.MinEdge + lower.normalize() * padding;
    vector3d<float> upper = box.MaxEdge - center;
    const vector3d<float> maximum = upper.normalize() * padding + box.MaxEdge;
    float nearDistance;
    float farDistance;
    return aabbox3d<float>(minimum, maximum).intersectsWithSegment(ray, nearDistance, farDistance);
}
}

LevelObject* HudScreen::getClickedTarget(glitch::core::line3d<float> ray, bool primary) const
{
    LevelObject* object = GameObjectManager::s_gom->GetFirst(0);
    while (object) {
        if (primary && LevelObject::s_type[object->getObjectType()] != 8) {
            object = object->next;
            continue;
        }
        if (!object->isEnabled() || !object->sceneNode || !object->sceneNode->isVisible() ||
            !object->isVisibleOnScreen() || !(object->flags & 4) || object->isDead()) {
            object = object->next;
            continue;
        }
        if (LevelObject::s_type[object->getObjectType()] == 8 && static_cast<Character*>(object)->isInAVehicle()) {
            object = object->next;
            continue;
        }

        MeshNode* mesh = object->getSkinMesh();
        if (!mesh) {
            object = object->next;
            continue;
        }
        float padding = object->GetPosition().getDistanceFromSQ(ray.start) / 40000.0f;
        if (LevelObject::s_type[object->getObjectType()] == 8 && (Player::s_player->flags & 1))
            padding += padding;

        if (clickTest(mesh, GameObjectManager::isVehicle(object), padding, ray))
            break;
        object = object->next;
    }
    return object;
}
