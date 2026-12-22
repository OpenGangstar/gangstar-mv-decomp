// MiniMap::registerForMapTracking, reconstructed from Miami retail assembly.
// The tracked objects form a circular doubly linked list whose sentinel sits
// at MiniMap +92; each 20-byte node carries the object, its icon and a flag.

class ASprite;

class AnimObject {
public:
    AnimObject();
    void SetAnim(int animation);

private:
    unsigned char unknown0[40];

public:
    ASprite* sprite;  // +40
};

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define MINIMAP_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\MiniMap.cpp"

class LevelObject {
public:
    int getMapIcon() const;
};

class MiniMap {
public:
    void registerForMapTracking(LevelObject* object, bool flag);

private:
    struct NodeBase {
        NodeBase* next;
        NodeBase* prev;
    };

    struct Node : NodeBase {
        LevelObject* object;  // +8
        AnimObject* icon;     // +12
        bool flag;            // +16
    };

    unsigned char unobserved0[44];
    ASprite* sprite;  // +44
    unsigned char unobserved48[44];
    NodeBase tracked;  // +92
};

void MiniMap::registerForMapTracking(LevelObject* object, bool flag)
{
    if (object->getMapIcon() == -1)
        return;

    NodeBase* it = tracked.next;
    while (it != &tracked && object != static_cast<Node*>(it)->object)
        it = it->next;
    if (it != &tracked)
        return;

    AnimObject* icon = new (MINIMAP_SOURCE, 90, 1) AnimObject();
    icon->sprite = sprite;
    icon->SetAnim(object->getMapIcon());

    Node* node = static_cast<Node*>(CustomAlloc(sizeof(Node)));
    node->flag = flag;
    node->icon = icon;
    node->object = object;
    NodeBase* last = tracked.prev;
    node->next = &tracked;
    node->prev = last;
    last->next = node;
    tracked.prev = node;
}
