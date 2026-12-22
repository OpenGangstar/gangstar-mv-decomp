// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:358. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: pools vector +24, pool node vector +24, node
// scene node +4, parameters +8 and the setupSceneNode result at +16.

namespace glitch {
namespace scene {
class ISceneNode;
} // namespace scene
} // namespace glitch

template<class T> class GameVector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int n) { return start[n]; }

    T* start;
    T* finish;
    T* endOfStorage;
};

class LevelObject {
public:
    virtual void* grabSceneNode(int id, void*** parameters);
    virtual void dropSceneNode();
    virtual void* setupSceneNode(int id, glitch::scene::ISceneNode* node, int count,
                                 void** parameters); // +8
};

struct Node {
    void setupUnmanaged(int parameterCount);

    bool available;
    glitch::scene::ISceneNode* sceneNode; // +4
    void** parameters;                    // +8
    int unknown12;
    void* setup;                          // +16
};

class SceneNodeManager {
public:
    bool manage(int poolID, LevelObject* owner, int count);

    struct Pool {
        unsigned char unknown0[24];
        GameVector<Node*> nodes; // +24
    };

private:
    unsigned char unknown0[24];
    GameVector<Pool*> pools; // +24
};

bool SceneNodeManager::manage(int poolID, LevelObject* owner, int count)
{
    if (poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size() || !owner)
        return false;
    if (count > 0) {
        Pool* pool = pools[poolID];
        const int size = pool->nodes.size();
        for (int i = 0; i < size; ++i) {
            if (!pool->nodes[i]->parameters) {
                pool->nodes[i]->setupUnmanaged(count);
                Node* node = pool->nodes[i];
                node->setup = owner->setupSceneNode(poolID, node->sceneNode, count, node->parameters);
            }
        }
    }
    return true;
}
