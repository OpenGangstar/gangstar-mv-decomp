// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/SceneNodeManager.cpp:70 and :378-403.
// See src/game/world/WCH-LICENSE.txt. The PoolIndex lookup is a modified,
// restricted adaptation of licensed STLport _tree.h _M_find as in WCH.
// Partial Miami ABI views only: the pool index sits at +0, the CRC table at
// +36, the update timer at +0x424 and its interval at +0x428.

// Miami report() only forwards to one virtual slot (+12) of an object
// reached through Application +0x179bc and +0x20; the names are unknown.
struct ReportTarget {
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void report(); // +12
};

struct ReportOwner {
    unsigned char unknown0[0x20];
    ReportTarget* target; // +0x20
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    ReportOwner* reportOwner; // +0x179bc
};

class SceneNodeManager {
public:
    void update(int elapsed);
    int getPoolID(int key) const;
    void report() const;
    void reclaimGarbage(bool force);

private:
    struct PoolIndexLink {
        bool color;
        PoolIndexLink* parent; // +4
        PoolIndexLink* left;   // +8
        PoolIndexLink* right;  // +12
    };
    struct PoolIndexValue {
        const int first; // +16
        int second;      // +20
    };
    struct PoolIndexNode : PoolIndexLink {
        PoolIndexValue value;
    };
    struct PoolIndex {
        struct Iterator {
            explicit Iterator(PoolIndexLink* pointer) : node(pointer) {}
            const PoolIndexValue* operator->() const
            {
                return &static_cast<PoolIndexNode*>(node)->value;
            }
            bool operator==(Iterator other) const { return node == other.node; }
            PoolIndexLink* node;
        };
        PoolIndexLink* _M_find(const int& key) const;
        Iterator find(const int& key) const { return Iterator(_M_find(key)); }
        Iterator end() const { return Iterator(const_cast<PoolIndexLink*>(&header)); }
        PoolIndexLink header;
        unsigned int size;
        bool compareState;
    };

    PoolIndex poolIndex;            // +0
    unsigned char unknown24[12];    // +24 pool vector
    unsigned int crcTable[256];     // +36
    int updateTimeRemaining;        // +0x424
    int updateInterval;             // +0x428
};

inline SceneNodeManager::PoolIndexLink* SceneNodeManager::PoolIndex::_M_find(const int& key) const
{
    PoolIndexLink* result = const_cast<PoolIndexLink*>(&header);
    PoolIndexLink* node = header.parent;
    while (node != 0) {
        if (!(static_cast<PoolIndexNode*>(node)->value.first < key)) {
            result = node;
            node = node->left;
        } else {
            node = node->right;
        }
    }
    if (result != &header) {
        if (key < static_cast<PoolIndexNode*>(result)->value.first)
            result = const_cast<PoolIndexLink*>(&header);
    }
    return result;
}

void SceneNodeManager::update(int elapsed)
{
    if (updateInterval > 0) {
        updateTimeRemaining -= elapsed;
        if (updateTimeRemaining < 0) {
            updateTimeRemaining = updateInterval;
            reclaimGarbage(false);
        }
    }
}

int SceneNodeManager::getPoolID(int key) const
{
    PoolIndex::Iterator result = poolIndex.find(key);
    return result == poolIndex.end() ? -1 : result->second;
}

void SceneNodeManager::report() const
{
    Application::GetInstance()->reportOwner->target->report();
}
