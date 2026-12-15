// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/WeaponManager.cpp:39. See src/game/world/WCH-LICENSE.txt.
// Miami's WeaponManager is much smaller than WCH's: the retail constructor only
// clears the two hand nodes, and init, clean and the destructors are empty.

namespace glitch { namespace scene { class ISceneNode; } }

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    void init();
    void clean();
    glitch::scene::ISceneNode* getLHWeaponNode();
    glitch::scene::ISceneNode* getRHWeaponNode();

private:
    glitch::scene::ISceneNode* rightNode; // +0x00
    glitch::scene::ISceneNode* leftNode;  // +0x04
};

WeaponManager::WeaponManager()
{
    rightNode = 0;
    leftNode = 0;
}

void WeaponManager::init()
{
}

WeaponManager::~WeaponManager()
{
}

void WeaponManager::clean()
{
}

glitch::scene::ISceneNode* WeaponManager::getLHWeaponNode() { return leftNode; }
glitch::scene::ISceneNode* WeaponManager::getRHWeaponNode() { return rightNode; }
