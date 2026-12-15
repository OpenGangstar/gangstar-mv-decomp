// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp:232. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. The scene node is at LevelObject +16 and
// setRotation(quaternion) is scene-node vtable slot 39 (+156).

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    T X, Y, Z;
};

struct quaternion {
    explicit quaternion(const vector3d<float>& euler) { set(euler.X, euler.Y, euler.Z); }
    quaternion& set(float x, float y, float z);
    float X, Y, Z, W;
};
} // namespace core

namespace scene {
class ISceneNode {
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
    virtual void slot36(); virtual void slot37(); virtual void slot38();
    virtual void setRotation(const core::quaternion& rotation); // +156
};
} // namespace scene
} // namespace glitch

class LevelObject {
public:
    void SetRotation(const glitch::core::vector3d<float>& rotation);

private:
    unsigned char unknown0[16];
    glitch::scene::ISceneNode* sceneNode; // +16
};

void LevelObject::SetRotation(const glitch::core::vector3d<float>& rotation)
{
    if (sceneNode)
        sceneNode->setRotation(glitch::core::quaternion(rotation * 0.017453292f));
}
