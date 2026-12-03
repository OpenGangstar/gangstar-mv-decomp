// Adapted from MIT-licensed WCH SceneNodeManager.cpp:128, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
namespace glitch {
namespace core {
template<class T> class CMatrix4;
template<class T> class vector3d;
class quaternion;
}
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}

// Consumed timer slot from Miami's primary table.
class ITimer {
public:
    virtual ~ITimer();
    virtual void onDelete();
    virtual unsigned int getRealTime() const;
};

namespace scene {

class ISceneNodeAnimator;
class ITriangleSelector;

// Independently identified Miami primary slots through getGameData.
// Uncalled declarations describe slot order and leave the wider SDK types open.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);
    virtual bool removeChild(ISceneNode* child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual const void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
    virtual void setPosition(const core::vector3d<float>&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void*);
    virtual void* getGameData() const;
};

}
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

class SceneNodeManager {
public:
    bool drop(int poolID, glitch::scene::ISceneNode* node);

private:
    struct Node {
        bool available;
        glitch::scene::ISceneNode* sceneNode;
        unsigned int unobserved8;
        unsigned int lastAccessTime;
    };

    struct Pool {
        unsigned char beforeLastResizeTime[12];
        unsigned int lastResizeTime;
        int activeCount;
        unsigned int unobserved20;
        Node** nodes;
        Node** nodesEnd;
    };

    unsigned char beforePools[24];
    Pool** pools;
    Pool** poolsEnd;
};

bool SceneNodeManager::drop(int poolID, glitch::scene::ISceneNode* node)
{
    Pool* pool;
    int size;
    int index;
    int nodeIndex;
    if (!node || poolID < 0 || static_cast<unsigned int>(poolID) >= static_cast<unsigned int>(poolsEnd - pools))
        return false;
    goto search;

found:
    pool->nodes[nodeIndex]->available = true;
    {
        Node* stamped = pool->nodes[nodeIndex];
        const ApplicationDeviceView* application = reinterpret_cast<const ApplicationDeviceView*>(Application::GetInstance());
        const unsigned int now = application->device->timer->getRealTime();
        stamped->lastAccessTime = now;
        pool->lastResizeTime = now;
    }
    if (node->getGameData()) {
        pool->nodes[nodeIndex]->lastAccessTime = 0;
        pool->lastResizeTime = 0;
    }
    if (size - pool->activeCount != index) {
        Node* entry = pool->nodes[nodeIndex];
        pool->nodes[nodeIndex] = pool->nodes[size - pool->activeCount];
        pool->nodes[size - pool->activeCount] = entry;
    }
    --pool->activeCount;
    node->setVisible(false);
    return true;

search:
    pool = pools[poolID];
    size = pool->nodesEnd - pool->nodes;
    if (!pool->activeCount)
        return false;
    {
        const int stop = size - pool->activeCount - 1;
        index = size - 1;
        nodeIndex = index;
        // The native loop visits the active suffix from its last entry.
        for (int nextIndex = size - 2; ; --index, nodeIndex = nextIndex--) {
            if (index <= stop)
                return false;
            if (pool->nodes[nodeIndex]->sceneNode == node)
                goto found;
        }
    }
}
