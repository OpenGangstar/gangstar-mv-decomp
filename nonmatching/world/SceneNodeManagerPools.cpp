// Reconstructed from Miami retail assembly (SceneNodeManager.cpp).
// Returns pooled scene nodes and frees idle ones. In-use nodes sit at the
// end of each pool's vector; free ones come first.

namespace glitch {
namespace scene {
class ISceneNode {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual void v014();
    virtual void v018();
    virtual void v01c();
    virtual void v020();
    virtual void v024();
    virtual void v028();
    virtual void v02c();
    virtual void v030();
    virtual void v034();
    virtual void v038();
    virtual void v03c();
    virtual void v040();
    virtual void v044();
    virtual void setVisible(bool visible);      // +0x48
    virtual void v04c();
    virtual void v050();
    virtual void v054();
    virtual void v058();
    virtual void v05c();
    virtual void v060();
    virtual void v064();
    virtual void v068();
    virtual void v06c();
    virtual void v070();
    virtual void v074();
    virtual void v078();
    virtual void v07c();
    virtual void v080();
    virtual void v084();
    virtual void v088();
    virtual void v08c();
    virtual void v090();
    virtual void v094();
    virtual void v098();
    virtual void v09c();
    virtual void v0a0();
    virtual void v0a4();
    virtual void v0a8();
    virtual void v0ac();
    virtual void v0b0();
    virtual void v0b4();
    virtual void v0b8();
    virtual void v0bc();
    virtual void v0c0();
    virtual void v0c4();
    virtual bool isAnimated();                   // +0xc8
};
}
}

class ITimer {
public:
    virtual void v00();
    virtual void v04();
    virtual void v08();
    virtual unsigned int getTime();     // +0x0c
};

struct GlitchDevice {
    unsigned char unknown0[32];
    ITimer* timer;              // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    GlitchDevice* device;       // +0x179bc
};

template <class T>
class GameAllocator {
};

namespace std {
template <class T, class Alloc>
class vector {
public:
    unsigned int size() const { return _M_finish - _M_start; }
    T& operator[](unsigned int i) { return _M_start[i]; }
    void pop_back() { --_M_finish; }

    T* _M_start;
    T* _M_finish;
    T* _M_end_of_storage;
};
}

class Node {
public:
    ~Node();

    bool free;                              // +0x00
    glitch::scene::ISceneNode* sceneNode;   // +0x04
    int unknown8;
    unsigned int lastUseTime;               // +0x0c
    int unknown10;
};

class Pool {
public:
    const char* fileName;
    void* factory;
    int unknown8;
    unsigned int lastUseTime;                       // +0x0c
    int usedCount;                                  // +0x10
    int count;                                      // +0x14
    std::vector<Node*, GameAllocator<Node*> > nodes; // +0x18
};

class SceneNodeManager {
public:
    bool drop(int pool, glitch::scene::ISceneNode* sceneNode);
    void reclaimGarbage(bool force);

    unsigned char unknown0[24];
    std::vector<Pool*, GameAllocator<Pool*> > pools; // +0x18
};

bool SceneNodeManager::drop(int poolIndex, glitch::scene::ISceneNode* sceneNode)
{
    if (!sceneNode || poolIndex < 0 || (unsigned int)poolIndex >= pools.size())
        return false;
    Pool* pool = pools[poolIndex];
    int size = pool->nodes.size();
    if (pool->usedCount == 0)
        return false;
    int i = size - 1;
    while (true) {
        if (size - pool->usedCount > i)
            return false;
        if (pool->nodes[i]->sceneNode == sceneNode)
            break;
        --i;
    }
    pool->nodes[i]->free = true;
    Node* node = pool->nodes[i];
    pool->lastUseTime = node->lastUseTime = Application::GetInstance()->device->timer->getTime();
    if (sceneNode->isAnimated()) {
        pool->nodes[i]->lastUseTime = 0;
        pool->lastUseTime = 0;
    }
    int first = size - pool->usedCount;
    if (first != i) {
        Node* swap = pool->nodes[i];
        pool->nodes[i] = pool->nodes[first];
        pool->nodes[size - pool->usedCount] = swap;
    }
    --pool->usedCount;
    sceneNode->setVisible(false);
    return true;
}

void SceneNodeManager::reclaimGarbage(bool force)
{
    unsigned int now = Application::GetInstance()->device->timer->getTime();
    for (Pool** it = pools._M_start; it != pools._M_finish; ++it) {
        Pool* pool = *it;
        int size = pool->nodes.size();
        if (pool->count >= size)
            continue;
        if (now - pool->lastUseTime <= 1000 && !force)
            continue;
        for (int i = 0; i < size && pool->nodes[i]->free && pool->count < size; ++i) {
            Node* node = pool->nodes[i];
            if (now - node->lastUseTime > 1000) {
                delete node;
                pool->nodes[i] = pool->nodes[size - pool->usedCount - 1];
                --i;
                pool->nodes[size - pool->usedCount - 1] = pool->nodes[size - 1];
                --size;
                pool->nodes.pop_back();
            }
        }
    }
}
