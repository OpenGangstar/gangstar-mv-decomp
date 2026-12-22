// Reconstructed from Miami retail assembly.
// Unlocks a teleport: when it is more than 10000 units from the camera it is
// flagged and re-added to the object manager, otherwise its own handler runs;
// either way it is registered for minimap tracking. Uncalled virtuals are
// placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

class LevelObject;

class Camera {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual const glitch::core::vector3d<float>& getAbsolutePosition() const; // +160
};

class CameraManager {
public:
    static CameraManager* getInstance();
    Camera* camera;
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool always);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    char unknown0[156];
    MiniMap* miniMap; // +156
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;
    virtual ~GameObjectManager();
    virtual void Remove(LevelObject* object);
    void Add(LevelObject* object, int list);
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> getPosition() const; // +92
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42(); // +168

    unsigned short flags; // +4
};

class Teleport : public LevelObject {
public:
    void unlock();
};

void Teleport::unlock()
{
    glitch::core::vector3d<float> position = getPosition();
    const glitch::core::vector3d<float>& cameraPosition =
        CameraManager::getInstance()->camera->getAbsolutePosition();
    if ((position - cameraPosition).getLengthSQ() > 100000000.0f) {
        flags |= 1;
        GameObjectManager::s_gom->Remove(this);
        GameObjectManager::s_gom->Add(this, 1);
    } else {
        slot42();
    }
    MiniMap* miniMap = CHudManager::s_hudManager->miniMap;
    if (miniMap)
        miniMap->registerForMapTracking(this, false);
}
