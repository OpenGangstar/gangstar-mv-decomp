// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp:126-191 and :462-482. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Unnamed virtual slots are placeholders; the
// named slot offsets are the ones observed in the Miami call sites.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    T X, Y, Z;
};

template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};

struct quaternion {
    float X, Y, Z, W;
};

template <class T> struct CMatrix4 {
    const T& operator[](unsigned int index) const { return M[index]; }
    T M[16];
};
typedef CMatrix4<float> matrix4;
} // namespace core

namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12();
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const; // +52
    virtual const core::matrix4& getAbsoluteTransformation() const;          // +56
    virtual void slot15(); virtual void slot16(); virtual void slot17(); virtual void slot18();
    virtual void slot19(); virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void slot23(); virtual void slot24(); virtual void slot25(); virtual void slot26();
    virtual void slot27(); virtual void slot28(); virtual void slot29(); virtual void slot30();
    virtual void slot31(); virtual void slot32(); virtual void slot33(); virtual void slot34();
    virtual void slot35(); virtual void slot36(); virtual void slot37();
    virtual const core::quaternion& getRotation() const;            // +152
    virtual void setRotation(const core::quaternion& rotation);     // +156
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);             // +184

    core::vector3d<float> getAbsolutePosition() const;
};

struct SViewFrustum {
    bool intersects(const core::aabbox3d<float>& box) const;
};

class ICameraSceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
    virtual void slot48(); virtual void slot49(); virtual void slot50(); virtual void slot51();
    virtual void slot52(); virtual void slot53(); virtual void slot54(); virtual void slot55();
    virtual void slot56(); virtual void slot57(); virtual void slot58(); virtual void slot59();
    virtual void slot60(); virtual void slot61(); virtual void slot62(); virtual void slot63();
    virtual void slot64(); virtual void slot65(); virtual void slot66(); virtual void slot67();
    virtual void slot68(); virtual void slot69(); virtual void slot70(); virtual void slot71();
    virtual void slot72(); virtual void slot73(); virtual void slot74(); virtual void slot75();
    virtual void slot76(); virtual void slot77(); virtual void slot78(); virtual void slot79();
    virtual void slot80();
    virtual const SViewFrustum* getViewFrustum() const; // +324
};
} // namespace scene
} // namespace glitch

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() { return camera; }

private:
    glitch::scene::ICameraSceneNode* camera; // +0
};

// Only the two physics-info words read by GetMatID/GetTriID.
struct LevelObjectPhysicsInfoView {
    unsigned short materialID; // +0
    unsigned short triangleID; // +2
};

struct PhysicAttributes {
    unsigned char unknown0[48];
    LevelObjectPhysicsInfoView* info; // +48
};

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37();
    virtual void* getSkinMesh(); // +152

    void OnSpawn();
    void OnDespawn();
    unsigned short GetMatID() const;
    unsigned short GetTriID() const;
    bool isEnabled() const;
    void SetPosition(const glitch::core::vector3d<float>& position);
    void SetRotation(const glitch::core::quaternion& rotation);
    const glitch::core::quaternion& GetRotation() const;
    glitch::core::vector3d<float> GetRight() const;
    glitch::core::vector3d<float> GetFront() const;
    glitch::core::vector3d<float> GetPosition() const;
    bool isVisibleOnScreen();

private:
    unsigned short flags;                    // +4, bit 0 = enabled
    unsigned char unknown6[10];
    glitch::scene::ISceneNode* sceneNode;    // +16
    unsigned char unknown20[4];
    PhysicAttributes* physicAttributes;      // +24
};

void LevelObject::OnSpawn()
{
    flags |= 0x81;
}

void LevelObject::OnDespawn()
{
    flags &= ~1u;
}

unsigned short LevelObject::GetMatID() const
{
    return physicAttributes->info->materialID;
}

unsigned short LevelObject::GetTriID() const
{
    return physicAttributes->info->triangleID;
}

bool LevelObject::isEnabled() const
{
    return flags & 1;
}

void LevelObject::SetPosition(const glitch::core::vector3d<float>& position)
{
    if (sceneNode) {
        sceneNode->setPosition(position);
        sceneNode->updateAbsolutePosition(false);
    }
}

void LevelObject::SetRotation(const glitch::core::quaternion& rotation)
{
    if (sceneNode)
        sceneNode->setRotation(rotation);
}

const glitch::core::quaternion& LevelObject::GetRotation() const
{
    return sceneNode->getRotation();
}

glitch::core::vector3d<float> LevelObject::GetRight() const
{
    const glitch::core::matrix4& matrix = sceneNode->getAbsoluteTransformation();
    return -glitch::core::vector3d<float>(matrix[0], matrix[1], matrix[2]);
}

glitch::core::vector3d<float> LevelObject::GetFront() const
{
    const glitch::core::matrix4& matrix = sceneNode->getAbsoluteTransformation();
    return -glitch::core::vector3d<float>(matrix[4], matrix[5], matrix[6]);
}

glitch::core::vector3d<float> LevelObject::GetPosition() const
{
    return sceneNode->getAbsolutePosition();
}

bool LevelObject::isVisibleOnScreen()
{
    glitch::scene::ISceneNode* mesh = static_cast<glitch::scene::ISceneNode*>(getSkinMesh());
    if (!mesh)
        return false;
    const glitch::scene::SViewFrustum* frustum =
        CameraManager::getInstance()->getCamera()->getViewFrustum();
    return frustum->intersects(mesh->getTransformedBoundingBox());
}
