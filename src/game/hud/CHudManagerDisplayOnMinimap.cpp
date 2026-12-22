// CHudManager::displayOnMinimap, reconstructed from Miami retail assembly.
// Bit 0x20 of LevelObject +4 records that the object is tracked on the map.

class LevelObject {
public:
    unsigned char unobserved0[4];
    unsigned short flags;  // +4
};

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject* object);
    void registerForMapTracking(LevelObject* object, bool flag);
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool display, bool flag);

    static CHudManager* s_hudManager;

private:
    unsigned char unobserved0[156];
    MiniMap* miniMap;  // +156
};

void CHudManager::displayOnMinimap(LevelObject* object, bool display, bool flag)
{
    CHudManager* hud = s_hudManager;
    object->flags &= ~0x20;
    if (hud->miniMap)
        hud->miniMap->deregisterForMapTracking(object);
    if (display && !(object->flags & 0x20)) {
        if (hud->miniMap)
            hud->miniMap->registerForMapTracking(object, flag);
        object->flags |= 0x20;
    }
}
