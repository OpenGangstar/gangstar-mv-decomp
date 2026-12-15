// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/MiniMap.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami unlinks the tracking node itself and frees it with CustomFree.

class LevelObject {
public:
    int getMapIcon() const;
};

class AnimObject {
public:
    ~AnimObject();
};

void operator delete(void*) throw();
void CustomFree(void* pointer, int pool);

struct TrackingNode {
    TrackingNode* next;  // +0
    TrackingNode* prev;  // +4
    LevelObject* object; // +8
    AnimObject* marker;  // +12
};

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject* object);

private:
    unsigned char unobserved0[92];
    TrackingNode tracked; // +92, list sentinel
};

void MiniMap::deregisterForMapTracking(LevelObject* object)
{
    if (object->getMapIcon() == -1)
        return;
    TrackingNode* node = tracked.next;
    while (node != &tracked && node->object != object)
        node = node->next;
    if (node == &tracked)
        return;
    delete node->marker;
    TrackingNode* next = node->next;
    TrackingNode* prev = node->prev;
    prev->next = next;
    next->prev = prev;
    CustomFree(node, 0);
}
