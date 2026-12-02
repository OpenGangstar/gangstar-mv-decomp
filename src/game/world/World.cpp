// Adapted from OpenGangstar/gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/World.cpp. License retained in ../rendering/WCH-LICENSE.txt.
class GameObject;

// Partial declaration for a function that does not access object storage.
class World {
public:
    bool GetGameObjectByName(GameObject**, int&, const char*);
};

// Return type follows the reference's provisional declaration.
bool World::GetGameObjectByName(GameObject**, int&, const char*)
{
    return false;
}
