// Algorithm lead: pinned MIT-licensed WCH Race.cpp:60-78 at
// 69988911f45f44aa0abe5305ed57be7161e1d984; see WCH-LICENSE.txt.
// Miami behavior/layout/virtual identities are independently observed.
// Isolated ABI views only; unused virtual return types remain provisional.
class Vehicle;
class Path;
class b2Body;
namespace Structs { struct GameObjectBasic; }
namespace glitch {
namespace core { template<class T> class vector3d; class quaternion; }
namespace scene { class ISceneNode; }
namespace video { class IVideoDriver; }
namespace collada { class CColladaFactory; }
}

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual glitch::core::vector3d<float> getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float>&);
    virtual void SetRotation(const glitch::core::vector3d<float>&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual b2Body* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    void showHighlight(int);
};

class Character : public LevelObject {
public:
    // Actual named extension through the consumed getVehicle slot0x10c.
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void Load(const Structs::GameObjectBasic&, glitch::collada::CColladaFactory*);
    virtual void aiSetIntention(int);
    virtual void finishedStopDriving();
    virtual bool hasMeleeToken() const;
    virtual void accelerate(float);
    virtual void brake(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void render();
    virtual void setVehicle(Vehicle*);
    // The original return pointee type is not encoded; only unchanged r0 is used.
    virtual LevelObject* getVehicle() const;
    void clearFollowPath();
    void setDriveRecklessly(bool);

    // The interval before the two observed words is unexamined storage, not a
    // complete Character layout or an allocation/sizeof contract.
    unsigned char unobserved4[1432];
    unsigned int unknown59c;
    int unknown5a0;
};

class Player {
public:
    static Player* s_player;
    Character* characterContext()
    {
        return reinterpret_cast<Character*>(reinterpret_cast<unsigned char*>(this) + 4);
    }
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject*, bool, bool);
};
class MenuManager {
public:
    // Numeric identities only; original enum semantics/complete members unknown.
    enum eText { ObservedText13 = 13, ObservedText19 = 19 };
    static MenuManager* getInstance();
    void setText(eText, int, int*);
};

class Race {
public:
    virtual ~Race();
    void reset();
private:
    LevelObject* marker4;
    LevelObject* marker8;
    int opponentCount;
    int rank;
    int state;
    // Both constructors clear exactly these slots. The actual addOpponent
    // method does not check the count; no new bounds policy is introduced.
    Character* opponents[3];
};

void Race::reset()
{
    state = 0;
    Player::s_player->characterContext()->clearFollowPath();
    Player::s_player->characterContext()->unknown59c = 0;
    Player::s_player->characterContext()->unknown5a0 = -1;
    rank = 0;
    for (int i = 0; i < opponentCount; ++i) {
        LevelObject* vehicle = opponents[i]->getVehicle();
        if (vehicle) {
            CHudManager::displayOnMinimap(vehicle, false, true);
            vehicle->showHighlight(-1);
        }
        opponents[i]->clearFollowPath();
        opponents[i]->unknown59c = 0;
        opponents[i]->unknown5a0 = -1;
        opponents[i]->setDriveRecklessly(false);
        opponents[i]->Stop();
        opponents[i] = 0;
    }
    opponentCount = 0;
    if (marker8) {
        CHudManager::displayOnMinimap(marker8, false, true);
        marker8->disable();
    }
    if (marker4) {
        CHudManager::displayOnMinimap(marker4, false, true);
        marker4->disable();
    }
    MenuManager::getInstance()->setText(MenuManager::ObservedText19, -1, 0);
    MenuManager::getInstance()->setText(MenuManager::ObservedText13, -1, 0);
}
