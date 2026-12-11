// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp and Character.h.
// MIT notice retained in the WCH license and src/game/rendering/WCH-LICENSE.txt.

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int poolID, glitch::scene::ISceneNode* node);
};

// Isolated view of the verified static declarations. This function does not
// access a Character instance. The retail binary owns the separate storage.
class Character {
public:
    static void freeBloodObjects();

private:
    static bool b_isBloodOn;
    static int s_bloodpuddle;
    static int s_bloodsplash;
    static glitch::scene::ISceneNode* m_bloodSplash;
};

void Character::freeBloodObjects()
{
    if (b_isBloodOn) {
        SceneNodeManager::getInstance()->drop(s_bloodpuddle, 0);
        SceneNodeManager::getInstance()->drop(s_bloodsplash, m_bloodSplash);
        s_bloodpuddle = -1;
        s_bloodsplash = -1;
        m_bloodSplash = 0;
    }
}
