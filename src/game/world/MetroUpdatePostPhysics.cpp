// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Metro body +44 (b2Body position +4), scene node
// +16, path start Z +92. Scene-node slots 41 (+164) and 46 (+184).

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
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
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +164
    virtual void slot42(); virtual void slot43(); virtual void slot44(); virtual void slot45();
    virtual void updateAbsolutePosition(bool recursive);             // +184
};
} // namespace scene
} // namespace glitch

struct b2Vec2 {
    float x, y;
};

class b2Body {
public:
    int unknown0;
    b2Vec2 position; // +4
};

class LevelObject {
public:
    void Update(int elapsed);

    int unknown0;
    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode; // +16
};

class Metro : public LevelObject {
public:
    void updatePostPhysics();

private:
    unsigned char unknown20[24];
    b2Body* body; // +44
    unsigned char unknown48[44];
    float pathStartZ; // +92
};

void Metro::updatePostPhysics()
{
    Update(0);
    if (body) {
        glitch::core::vector3d<float> position(body->position.x * 100.0f,
                                               body->position.y * 100.0f, pathStartZ);
        if (sceneNode) {
            sceneNode->setPosition(position);
            sceneNode->updateAbsolutePosition(false);
        }
    }
}
