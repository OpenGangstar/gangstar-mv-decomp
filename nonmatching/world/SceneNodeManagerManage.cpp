// Adapted from WCH SceneNodeManager.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace scene {
class ISceneNode;
}
}

// Observed callback arguments. The native caller discards its result.
typedef void (*CleanupSceneNodeFunction)(int poolID, glitch::scene::ISceneNode* sceneNode,
                                         int count, void** parameters);

// Only the verified primary virtual prefix is modeled here.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int poolID, void*** parameters);
    virtual void dropSceneNode();
    // The native setup slot returns the cleanup pointer in r0. Its original typedef is open.
    virtual CleanupSceneNodeFunction setupSceneNode(int poolID, glitch::scene::ISceneNode* sceneNode,
                                                   int count, void** parameters);
};

class Node {
public:
    void setupUnmanaged(int count);
};

class SceneNodeManager {
public:
    bool manage(int poolID, LevelObject* owner, int count);
};

namespace {

struct NodeStorage {
    unsigned char unobservedPrefix[4];
    glitch::scene::ISceneNode* sceneNode;
    void** parameters;
    unsigned char unobservedMiddle[4];
    CleanupSceneNodeFunction cleanupWord;
};

struct PoolStorage {
    unsigned char unobservedPrefix[24];
    Node** nodesBegin;
    Node** nodesEnd;
};

struct ManagerStorage {
    unsigned char unobservedPrefix[24];
    PoolStorage** poolsBegin;
    PoolStorage** poolsEnd;
};

typedef char CheckSceneNodeManagerLayout[
    sizeof(Node*) == 4 && sizeof(CleanupSceneNodeFunction) == 4
    && __builtin_offsetof(NodeStorage, sceneNode) == 4
    && __builtin_offsetof(NodeStorage, parameters) == 8
    && __builtin_offsetof(NodeStorage, cleanupWord) == 16
    && __builtin_offsetof(PoolStorage, nodesBegin) == 24
    && __builtin_offsetof(PoolStorage, nodesEnd) == 28
    && __builtin_offsetof(ManagerStorage, poolsBegin) == 24
    && __builtin_offsetof(ManagerStorage, poolsEnd) == 28 ? 1 : -1];

} // namespace

bool SceneNodeManager::manage(int poolID, LevelObject* owner, int count)
{
    if (poolID < 0)
        return false;

    const ManagerStorage& manager = *reinterpret_cast<const ManagerStorage*>(this);
    PoolStorage** const pools = manager.poolsBegin;
    if (static_cast<unsigned int>(poolID) >= static_cast<unsigned int>(manager.poolsEnd - pools))
        return false;
    if (!owner)
        return false;
    if (count <= 0)
        return true;

    PoolStorage* const pool = pools[poolID];
    const int nodeCount = pool->nodesEnd - pool->nodesBegin;
    for (int i = 0; i < nodeCount; ++i) {
        Node* const node = pool->nodesBegin[i];
        if (!reinterpret_cast<NodeStorage*>(node)->parameters) {
            node->setupUnmanaged(count);

            NodeStorage* const prepared = reinterpret_cast<NodeStorage*>(pool->nodesBegin[i]);
            prepared->cleanupWord = owner->setupSceneNode(
                poolID, prepared->sceneNode, count, prepared->parameters);
        }
    }
    return true;
}
