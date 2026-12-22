// Adapted from gangstar-wch-decomp 69988911, src/game/hud/MiniMap.cpp:100. See src/game/world/WCH-LICENSE.txt.
// Miami layout: followed object +100, speed/scale range +128..+140, current
// scale +108; markers are advanced by the elapsed time as a float.

class AnimObject {
public:
    void UpdateFrame(float elapsed);
};

class LevelObject {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual float GetSpeed();  // slot 35 (+140)
};

class MiniMap {
public:
    void update(double elapsed);

private:
    struct TrackingLink {
        TrackingLink* next;
        TrackingLink* previous;
    };
    struct TrackingNode : TrackingLink {
        LevelObject* object;  // +8
        AnimObject* marker;   // +12
        bool flag;            // +16
    };

    unsigned char unobserved0[12];
    unsigned int flags;           // +12
    unsigned char unobserved16[76];
    TrackingLink trackedObjects;  // +92
    LevelObject* followedObject;  // +100
    unsigned char unobserved104[4];
    float scale;                  // +108
    unsigned char unobserved112[16];
    float minimumSpeed;           // +128
    float maximumSpeed;           // +132
    float minimumScale;           // +136
    float maximumScale;           // +140
};

void MiniMap::update(double elapsed)
{
    if (!followedObject || !(flags & 1))
        return;

    const float speed = followedObject->GetSpeed();
    if (speed <= minimumSpeed)
        scale = minimumScale;
    else if (speed < maximumSpeed)
        scale = minimumScale + (maximumScale - minimumScale)
            * ((speed - minimumSpeed) / (maximumSpeed - minimumSpeed));
    else
        scale = maximumScale;

    TrackingLink* const end = &trackedObjects;
    for (TrackingLink* link = trackedObjects.next; end != link; link = link->next) {
        TrackingNode* node = static_cast<TrackingNode*>(link);
        if (node->flag)
            node->marker->UpdateFrame(elapsed);
    }
}
