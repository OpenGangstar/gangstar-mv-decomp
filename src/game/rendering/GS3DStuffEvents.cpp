// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/GS3DStuff.cpp:1168 and :1212. See src/game/world/WCH-LICENSE.txt.
// Miami compiles out the debug printf/puts but keeps both event ID calls.

class IEvent {
public:
    virtual void unknown0() const;
    virtual void unknown1() const;
    virtual int getEventID() const; // vtable +0x08
};

class EventManager;
class WorldDescriptor;

class World {
public:
    static World* GetInstance();
    void AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPointsOnly);
};

class GS3DStuff {
public:
    void onEvent(const IEvent* event, const EventManager*);
    static void loadCityGameObjects(const WorldDescriptor& descriptor, bool spawnPointsOnly);
};

void GS3DStuff::onEvent(const IEvent* event, const EventManager*)
{
    event->getEventID();
    switch (event->getEventID()) {
    case 4:
        break;
    }
}

void GS3DStuff::loadCityGameObjects(const WorldDescriptor& descriptor, bool spawnPointsOnly)
{
    World::GetInstance()->AddFromDescriptor(descriptor, spawnPointsOnly);
}
