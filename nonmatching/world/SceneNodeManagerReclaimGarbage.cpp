// Adapted from MIT-licensed WCH SceneNodeManager.cpp:517, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
namespace glitch {
namespace scene {
class ISceneNode;
}

// Partial Miami timer dispatch prefix through the consumed real-time slot.
class ITimer {
public:
    virtual ~ITimer();
    virtual void onDelete();
    virtual unsigned int getRealTime() const;
};

}

class Application {
public:
    static Application* GetInstance();
};

namespace {

struct DeviceTimerView {
    unsigned char beforeTimer[32];
    glitch::ITimer* timer;
};

struct ApplicationDeviceView {
    unsigned char beforeDevice[0x179bc];
    DeviceTimerView* device;
};

}

struct Node {
    ~Node();

    bool available;
    glitch::scene::ISceneNode* sceneNode;
    void** parameters;
    unsigned int lastAccessTime;
};

struct Pool {
    unsigned char beforeLastResizeTime[12];
    unsigned int lastResizeTime;
    int activeCount;
    int constructedCount;
    Node** nodes;
    Node** nodesEnd;
};

// Partial game-state view. Node destruction remains the actual Miami helper.
class SceneNodeManager {
public:
    void reclaimGarbage(bool force);

private:
    unsigned char beforePools[24];
    Pool** pools;
    Pool** poolsEnd;
};

void SceneNodeManager::reclaimGarbage(bool force)
{
    const ApplicationDeviceView* application = reinterpret_cast<const ApplicationDeviceView*>(Application::GetInstance());
    const unsigned int now = application->device->timer->getRealTime();
    const unsigned int reclaimDelay = 1000;

    for (Pool** entry = pools; entry != poolsEnd; ++entry) {
        Pool* pool = *entry;
        int size = pool->nodesEnd - pool->nodes;
        if (size <= pool->constructedCount)
            continue;
        if (!(now - pool->lastResizeTime > reclaimDelay || force))
            continue;

        for (int i = 0; i < size; ++i) {
            Node* node = pool->nodes[i];
            if (!node->available || size <= pool->constructedCount)
                break;
            if (now - node->lastAccessTime > reclaimDelay) {
                delete node;
                pool->nodes[i] = pool->nodes[size - (pool->activeCount + 1)];
                pool->nodes[size - (pool->activeCount + 1)] = pool->nodes[size - 1];
                --size;
                --pool->nodesEnd;
                --i;
            }
        }
    }
}
