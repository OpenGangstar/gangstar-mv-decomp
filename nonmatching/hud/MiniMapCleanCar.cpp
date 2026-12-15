// Reconstructed from Miami retail assembly.
// MiniMap::cleanCarForMapTracking removes the first tracked, inactive vehicle
// from the tracking list and frees its marker.

class LevelObject {
public:
    unsigned char unobserved0[16];
    int activeState; // +16, zero when the object is no longer active
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class AnimObject {
public:
    ~AnimObject();
};

void operator delete(void*) throw();
void CustomFree(void* pointer, int pool);

// Tracking list node, allocated with CustomAlloc (20 bytes).
struct TrackingNode {
    TrackingNode* next;  // +0
    TrackingNode* prev;  // +4
    LevelObject* object; // +8
    AnimObject* marker;  // +12
};

class MiniMap {
public:
    void cleanCarForMapTracking();

private:
    unsigned char unobserved0[92];
    TrackingNode tracked; // +92, list sentinel (next/prev only)
};

void MiniMap::cleanCarForMapTracking()
{
    for (TrackingNode* node = tracked.next; node != &tracked; node = node->next) {
        LevelObject* object = node->object;
        if (object && object->activeState == 0 && GameObjectManager::isVehicle(object)) {
            delete node->marker;
            TrackingNode* next = node->next;
            TrackingNode* prev = node->prev;
            prev->next = next;
            next->prev = prev;
            CustomFree(node, 0);
            break;
        }
    }
}
