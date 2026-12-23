// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/vehicles/Vehicle.cpp:665. See src/game/world/WCH-LICENSE.txt.
// Miami Helicopter WarmUp override; same body as Vehicle::WarmUp with the
// class's own scene-node category.

class LevelObject {
protected:
    void WarmUp();

    static unsigned char s_nodePoolID[256];

    unsigned char unobservedPrefix[36];
    unsigned char objectType; // +0x24
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool manage(int poolID, LevelObject* owner, int category);
};

class Car : public LevelObject {
public:
    void WarmUp();
};

class Helicopter : public LevelObject {
public:
    void WarmUp();
};


void Helicopter::WarmUp()
{
    LevelObject::WarmUp();
    if (s_nodePoolID[objectType] != 0xff) {
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        manager->manage(s_nodePoolID[objectType], this, 28);
    }
}
