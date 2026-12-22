// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Metro derives from LevelObject; physics body +44,
// path endpoints +84/+96. Unnamed virtual slots are placeholders.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X, Y, Z;
};
} // namespace core
namespace collada {
class CColladaFactory;
} // namespace collada
} // namespace glitch

struct b2Vec2 {
    b2Vec2(float x, float y) : x(x), y(y) {}
    float x, y;
};

class b2Body {
public:
    void SetXForm(const b2Vec2& position, float angle);

    unsigned char unknown0[56];
    float angle; // +56
};

namespace Structs {
struct GameObjectBasic {};
struct Metro : GameObjectBasic {};
} // namespace Structs

class LevelObject {
public:
    virtual void* grabSceneNode(int id, void*** parameters); // +0
    virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual glitch::core::vector3d<float> GetPosition() const; // +92

    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);
    void SetPosition(const glitch::core::vector3d<float>& position);
};

class Metro : public LevelObject {
public:
    void setPathPos(const glitch::core::vector3d<float>& start,
                    const glitch::core::vector3d<float>& end);
    void Load(const Structs::Metro& data);
    void SetPosition(const glitch::core::vector3d<float>& position);

private:
    unsigned char unknown4[40];
    b2Body* body; // +44
    unsigned char unknown48[36];
    glitch::core::vector3d<float> pathStart; // +84
    glitch::core::vector3d<float> pathEnd;   // +96
};

void Metro::setPathPos(const glitch::core::vector3d<float>& start,
                       const glitch::core::vector3d<float>& end)
{
    pathStart = start;
    pathEnd = end;
}

void Metro::Load(const Structs::Metro& data)
{
    LevelObject::Load(data, 0);
    grabSceneNode(0, 0);
}

void Metro::SetPosition(const glitch::core::vector3d<float>& position)
{
    LevelObject::SetPosition(position);
    if (body) {
        float x = GetPosition().X / 100.0f;
        float y = GetPosition().Y / 100.0f;
        body->SetXForm(b2Vec2(x, y), body->angle);
    }
}
