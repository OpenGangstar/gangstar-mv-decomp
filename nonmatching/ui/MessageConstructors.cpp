// Adapted from gangstar-wch-decomp at 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp and Message.h, src/game/hud/HudElement.h, and
// src/game/core/FrameInterfaces.h and TouchInterfaces.h.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// MIT notice retained in the Miami repository at src/game/rendering/WCH-LICENSE.txt.

class ASprite;
struct HudTouchRegion;

class MenuManager {
public:
    // The call sites establish slot values 9 and 11. The full enum is unresolved.
    enum eText { ObservedSlot9 = 9, ObservedSlot11 = 11, TextForceWidth = 0x7fffffff };
};

class IUpdatable {
public:
    virtual ~IUpdatable();
    virtual void update(double) = 0;
};

class IDrawable {
public:
    virtual ~IDrawable();
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
};

class ITouchable {
public:
    virtual void processTouch(long) = 0;
    virtual void processTouchRelease() = 0;
    virtual bool isUsed() const = 0;
};

// Isolated layout and virtual declarations recovered from the two Miami
// vtables and the constructor call sites. The base storage remains partial.
class HudElement : public IUpdatable, public IDrawable, public ITouchable {
public:
    HudElement(ASprite*, int, bool);
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
    virtual bool isVisible() const;
    virtual bool isBlinking() const;
    virtual HudTouchRegion getTouchRegion();
    virtual void reset();
    virtual void setHand(bool);
    virtual void processTouch(long);
    virtual void processTouchRelease();
    virtual bool isUsed() const;
    virtual void setUsed(bool);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;

private:
    unsigned int flags;
    float touchRegion[4];
    unsigned int unknown32;
    unsigned int unknown36;
    bool wasInRegionLastFrame;
    ASprite* sprite;
    int frame;
    int unknown52;
    int unknown56;
    int unknown60;
    int unknown64;
    unsigned char unobserved68[20];
};

// Storage agrees with the independently reconstructed Miami AnimObject
// constructor. Keep the constructor itself external in this unit.
class AnimObject {
public:
    AnimObject();
    virtual void Update(int);
    void SetAnim(int animation, int frameLimit);

private:
    float x, y, z;
    int animation;
    float frame;
    int frameLimit;
    float speed;
    bool unknown32;
    float frameStep;

public:
    ASprite* sprite;
};

void* CustomAlloc(unsigned int, const char*, int, int);

inline void* operator new(__SIZE_TYPE__ size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class Message : public HudElement {
public:
    Message(ASprite*, MenuManager::eText, int messageAnimation, int defaultAnimation);
    virtual ~Message();
    virtual void draw2d() const;
    virtual void update(double);

private:
    AnimObject* animationObject;
    int messageAnimation;
    int defaultAnimation;
    MenuManager::eText textSlot;
    int timer;
    int animationId;
    int currentTextId;
    char messageText[32];
    bool timedDisplay;
    bool untimed;
    bool pendingMessage;
};

typedef char HudElementSize[sizeof(HudElement) == 88 ? 1 : -1];
typedef char AnimObjectSize[sizeof(AnimObject) == 44 ? 1 : -1];
typedef char MessageSize[sizeof(Message) == 152 ? 1 : -1];

Message::Message(ASprite* sprite, MenuManager::eText text, int message, int fallback)
    : HudElement(sprite, -1, true),
      messageAnimation(message), defaultAnimation(fallback), textSlot(text),
      timer(-1), animationId(-1), currentTextId(-1),
      timedDisplay(false), untimed(false), pendingMessage(false)
{
    animationObject = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Message.cpp",
                           22, 1) AnimObject;
    animationObject->sprite = sprite;
    animationObject->SetAnim(animationId, 0);
}
