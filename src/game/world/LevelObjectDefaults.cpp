// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp. See src/game/world/WCH-LICENSE.txt.
// Empty LevelObject base-class defaults. Return types are provisional where
// the retail body only loads zero.

namespace glitch {
namespace video {
class IVideoDriver;
} // namespace video
} // namespace glitch

struct b2Body;

class LevelObject {
public:
    void aiSetSource(LevelObject* source);
    LevelObject* aiGetSource() const;
    void aiSetDestination(LevelObject* destination);
    LevelObject* aiGetDestination() const;
    LevelObject* aiGetTarget() const;
    LevelObject* aiGetVehicle() const;
    int getTargetingOffset() const;
    void setSpawnType(int type);
    b2Body* getBody() const;
    bool isDead() const;
    int getSpeed() const;
    void WarmUp();
    void Stop();
    void debug(glitch::video::IVideoDriver* driver);
    void init();
    void clean();
};

void LevelObject::aiSetSource(LevelObject*) {}
LevelObject* LevelObject::aiGetSource() const { return 0; }
void LevelObject::aiSetDestination(LevelObject*) {}
LevelObject* LevelObject::aiGetDestination() const { return 0; }
LevelObject* LevelObject::aiGetTarget() const { return 0; }
LevelObject* LevelObject::aiGetVehicle() const { return 0; }
int LevelObject::getTargetingOffset() const { return 0; }
void LevelObject::setSpawnType(int) {}
b2Body* LevelObject::getBody() const { return 0; }
bool LevelObject::isDead() const { return true; }
int LevelObject::getSpeed() const { return 0; }
void LevelObject::WarmUp() {}
void LevelObject::Stop() {}
void LevelObject::debug(glitch::video::IVideoDriver*) {}
void LevelObject::init() {}
void LevelObject::clean() {}
