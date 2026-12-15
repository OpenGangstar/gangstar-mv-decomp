// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/BulletTraceManager.cpp:31. See src/game/world/WCH-LICENSE.txt.
// Partial Miami layout: the impact node array pointer sits at +0x2fc.

namespace glitch { namespace scene { class ISceneNode; } }

class BulletTraceManager {
public:
    glitch::scene::ISceneNode** getImpacts();

private:
    unsigned char unknown000[0x2fc];
    glitch::scene::ISceneNode** impacts; // +0x2fc
};

glitch::scene::ISceneNode** BulletTraceManager::getImpacts()
{
    return impacts;
}
