// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.
// A character inside a vehicle is tracked through its vehicle. The fixed
// position and look-at offsets are the scene camera's own transform rotated
// by the target scene node's orientation.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(const vector3d& o) : X(o.X), Y(o.Y), Z(o.Z) {}
    vector3d& operator=(const vector3d& o) { X = o.X; Y = o.Y; Z = o.Z; return *this; }
    T X, Y, Z;
};
class quaternion {
public:
    vector3d<float> operator*(const vector3d<float>& v) const;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

class SceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37();
    virtual const glitch::core::quaternion& getAbsoluteRotation();  // +0x98
};

class LevelObject {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual vector3df GetPosition() const;  // +0x5c

    unsigned char unknown4[12];
    SceneNode* sceneNode;           // +0x10
    unsigned char unknown20[0x4c - 0x14];
};

class Character : public LevelObject {
public:
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66();
    virtual LevelObject* getVehicle();      // +0x10c

    bool isInAVehicle() const;
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class Camera {
public:
    virtual void v0(); virtual void v1();
    virtual void reset(int mode);   // +0x08
    void init(LevelObject* object, int mode);

    LevelObject* target;            // +0x04
    unsigned char unknown8[0x2c - 0x08];
};

class SceneCamera : public Camera, public LevelObject {
public:
    void init(LevelObject* object, int mode);

    vector3df lookAtLocal;          // +0x78
    vector3df positionOffset;       // +0x84
    vector3df lookAtOffset;         // +0x90
};

void SceneCamera::init(LevelObject* object, int)
{
    if (object && GameObjectManager::isCharacter(object)
        && static_cast<Character*>(object)->isInAVehicle())
        object = static_cast<Character*>(object)->getVehicle();
    Camera::init(object, 0);
    if (target) {
        positionOffset = target->sceneNode->getAbsoluteRotation() * GetPosition();
        lookAtOffset = target->sceneNode->getAbsoluteRotation() * lookAtLocal;
        reset(0);
    }
}
