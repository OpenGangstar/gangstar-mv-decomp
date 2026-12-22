// MiniMap destructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h. See src/game/world/WCH-LICENSE.txt.
// MiniMap derives from VirtualButton and owns a list of map icons at +92.
// The destructor deletes each icon's animation and unlinks and frees the
// node, then advances through the freed node's link as retail does; the
// list member then releases whatever remains.

class ASprite;

class AnimObject {
public:
    ~AnimObject();
};

void CustomFree(void* pointer, int flags);

struct IconNode {
    IconNode* next;
    IconNode* prev;
    int kind;
    AnimObject* animation;  // +12
};

struct IconList {
    ~IconList()
    {
        IconNode* node = head.next;
        while (reinterpret_cast<IconNode*>(&head) != node) {
            IconNode* current = node;
            node = node->next;
            CustomFree(current, 0);
        }
        head.next = reinterpret_cast<IconNode*>(&head);
        head.prev = reinterpret_cast<IconNode*>(&head);
    }

    struct iterator {
        IconNode* node;
        bool operator!=(const iterator& other) const { return node != other.node; }
        iterator& operator++() { node = node->next; return *this; }
    };

    iterator begin() { iterator it = { head.next }; return it; }
    iterator end() { iterator it = { reinterpret_cast<IconNode*>(&head) }; return it; }

    void erase(iterator position)
    {
        IconNode* next = position.node->next;
        IconNode* prev = position.node->prev;
        prev->next = next;
        next->prev = prev;
        CustomFree(position.node, 0);
    }
    struct {
        IconNode* next;
        IconNode* prev;
    } head;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long touch) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

struct HudTouchRegion {
    float coordinates[4];
};

class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
        virtual ~HudElement();
    virtual void update(double elapsed);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion() const;
    virtual void reset();
    virtual void setHand(bool hand);
    virtual void processTouch(long touch);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool used);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

protected:
    unsigned int flags;          // +12
    HudTouchRegion touchRegion;  // +16
    float unknown32;
    float unknown36;
    bool wasInRegionLastFrame;   // +40
    ASprite* sprite;             // +44
    int frame;                   // +48
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unobserved68[20];
};

class VirtualButton : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~VirtualButton() {}
protected:
    int buttonType;  // +88
};

class MiniMap : public VirtualButton {
public:
    virtual void update(double elapsed);
    virtual ~MiniMap();
private:
    IconList icons;  // +92
};

MiniMap::~MiniMap()
{
    // Erasing before advancing reads the link of the freed node.
    for (IconList::iterator it = icons.begin(); icons.end() != it; ++it) {
        delete it.node->animation;
        icons.erase(it);
    }
}
