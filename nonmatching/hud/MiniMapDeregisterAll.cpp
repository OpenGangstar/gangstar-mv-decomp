// Reconstructed from Miami retail assembly.
// Removes every tracked object from the minimap except pickups of type
// 21/22 and type-24 objects in state 5, freeing each entry's icon and
// list node. Retail advances past an entry with an object before testing
// it, so a kept-type check falls through to erase the following entry;
// that is reproduced here. The tracking list is an STLport-style doubly linked list
// whose nodes come from the game allocator.

void CustomFree(void* pointer, int category);

class AnimObject {
public:
    ~AnimObject();
};

class LevelObject {
public:
    static signed char s_type[];
    virtual void unknownLevelObjectSlot0();
    unsigned char unobserved4[32];
    unsigned char typeId;  // +36
    unsigned char unobserved37[43];
    int state;             // +80
};

struct MapTrackLink {
    MapTrackLink* next;
    MapTrackLink* prev;
};

struct MapTrackNode : public MapTrackLink {
    LevelObject* object;  // +8
    AnimObject* icon;     // +12
};

class MiniMap {
public:
    void deregisterAllForMapTracking();

    unsigned char unobserved0[92];
    MapTrackLink m_tracked;  // +92
};

void MiniMap::deregisterAllForMapTracking()
{
    MapTrackLink* link = m_tracked.next;
    while (link != &m_tracked) {
        LevelObject* object = static_cast<MapTrackNode*>(link)->object;
        if (object) {
            signed char type = LevelObject::s_type[object->typeId];
            link = link->next;
            if ((unsigned int)(type - 21) <= 1 || (type == 24 && object->state == 5))
                continue;
        }
        MapTrackNode* node = static_cast<MapTrackNode*>(link);
        if (node->icon)
            delete node->icon;
        MapTrackLink* next = node->next;
        MapTrackLink* prev = node->prev;
        prev->next = next;
        next->prev = prev;
        CustomFree(node, 0);
        link = next;
    }
}
