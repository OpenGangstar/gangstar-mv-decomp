// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Shop.cpp (Shop::unlock). Its MIT notice is retained in
// WCH-LICENSE.txt. Miami reads the camera through CameraManager's first
// field, the game object manager through GameObjectManager::s_gom and the
// minimap straight from CHudManager::s_hudManager.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}

    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T getDistanceFromSQ(const vector3d<T>& other) const
    {
        return vector3d<T>(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X;
    T Y;
    T Z;
};
}
}

class Camera {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual void unknown23();
    virtual void unknown24();
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual const glitch::core::vector3d<float>& getPosition() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();

    Camera* camera;
};

class LevelObject {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unknown24();
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual void unknown40();
    virtual void unknown41();
    virtual void enable();

    unsigned short flags;
};

class GameObjectManager {
public:
    static GameObjectManager* s_gom;

    virtual void unknown0();
    virtual void unknown1();
    virtual void Remove(LevelObject* object);

    void Add(LevelObject* object, int list);
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool track);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;
};

class Shop : public LevelObject {
public:
    void unlock();
};

void Shop::unlock()
{
    const glitch::core::vector3d<float> position = GetPosition();
    const float distanceSquared = position.getDistanceFromSQ(CameraManager::getInstance()->camera->getPosition());
    const float visibilityDistanceSquared = 100000000.0f;

    if (distanceSquared > visibilityDistanceSquared) {
        flags |= 1u;
        GameObjectManager::s_gom->Remove(this);
        GameObjectManager::s_gom->Add(this, 1);
    } else {
        enable();
    }

    MiniMap* map = CHudManager::s_hudManager->minimap;
    if (map)
        map->registerForMapTracking(this, false);
}
