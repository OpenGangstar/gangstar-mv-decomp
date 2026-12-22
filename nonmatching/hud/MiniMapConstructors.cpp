// MiniMap constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h. See src/game/world/WCH-LICENSE.txt.
// MiniMap is a VirtualButton (type 9) with an icon list at +92. It sets up
// the shared target marker and pulls its touch region in by the icon size.

class ASprite;

namespace EvVButton {
namespace ButtonType {
enum Type { Type0 };
}
}

class TargetMarker {
public:
    static TargetMarker* getInstance();
    void init(ASprite* sprite, int frame, int arrowFrame);
};

struct IconNode;

struct IconList {
    IconList() : count(0)
    {
        head.next = reinterpret_cast<IconNode*>(&head);
        head.prev = reinterpret_cast<IconNode*>(&head);
    }
    struct {
        IconNode* next;
        IconNode* prev;
    } head;
    int count;  // +8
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
    HudElement(ASprite* sprite, int frame, bool hand);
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
    VirtualButton(ASprite* sprite, int frame, EvVButton::ButtonType::Type type, bool hand);
    virtual void update(double elapsed);
    virtual ~VirtualButton() {}
protected:
    int buttonType;  // +88
};

class MiniMap : public VirtualButton {
public:
    MiniMap(ASprite* sprite, int frame, int markerFrame, int arrowFrame, int mapId);
    virtual void update(double elapsed);
    virtual ~MiniMap();
private:
    IconList icons;      // +92
    int iconSize;        // +104
    float zoom;          // +108
    int unknown112;
    int unknown116;
    int unknown120;
    int unknown124;
    float unknown128;
    float unknown132;
    float unknown136;
    float unknown140;
    int mapId;           // +144
};

MiniMap::MiniMap(ASprite* sprite, int frame, int markerFrame, int arrowFrame, int map)
    : VirtualButton(sprite, frame, static_cast<EvVButton::ButtonType::Type>(9), true),
      iconSize(4), zoom(1.0f),
      unknown112(0), unknown116(0), unknown120(0), unknown124(0),
      unknown128(20.0f), unknown132(100.0f), unknown136(0.9f), unknown140(1.5f),
      mapId(map)
{
    TargetMarker::getInstance()->init(sprite, markerFrame, arrowFrame);
    float margin = static_cast<float>(iconSize);
    float left = margin + touchRegion.coordinates[0];
    float top = margin + touchRegion.coordinates[1];
    touchRegion.coordinates[0] = left;
    touchRegion.coordinates[1] = top;
    touchRegion.coordinates[2] = touchRegion.coordinates[2] - margin;
    touchRegion.coordinates[3] = touchRegion.coordinates[3] - margin;
}
