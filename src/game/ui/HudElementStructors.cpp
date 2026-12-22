// Constructors and destructors of Miami HUD widgets inventoried as ui:
// Background, Cash (destructors only), Message and Shop.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h, src/game/ui/Background.h, Message.h and Shop.h.
// See src/game/world/WCH-LICENSE.txt. update() is declared ahead of each
// destructor so the class vtables stay external to this translation unit.

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation, int frame);
private:
    unsigned char unknown0[40];
public:
    ASprite* sprite;  // +40
};

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

#define MESSAGE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Message.cpp"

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

// irr::core::vector2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    vector2df(float x, float y) : X(x), Y(y) {}
    vector2df(const vector2df& other) : X(other.X), Y(other.Y) {}
    vector2df& operator=(const vector2df& other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }
    float X;
    float Y;
};

struct dimension2df {
    dimension2df(float width, float height) : Width(width), Height(height) {}
    float Width;
    float Height;
};

struct HudTouchRegion {
    HudTouchRegion(float x, float y, float x2, float y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    HudTouchRegion(const vector2df& position, const dimension2df& size)
        : UpperLeftCorner(position), LowerRightCorner(position.X + size.Width, position.Y + size.Height) {}
    vector2df UpperLeftCorner;
    vector2df LowerRightCorner;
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

class Background : public HudElement {
public:
    Background(ASprite* sprite, int frame);
    virtual void update(double elapsed);
    virtual ~Background();

private:
    bool blackoutActive;  // +88
    int blackoutElapsed;  // +92
};

Background::~Background()
{
}

Background::Background(ASprite* sprite, int frame) : HudElement(sprite, frame, false)
{
    blackoutElapsed = 0;
    blackoutActive = false;
}

class Cash : public HudElement {
public:
    virtual void update(double elapsed);
    virtual ~Cash();
};

Cash::~Cash()
{
}

namespace MenuManager {
enum eText {
};
}

class Message : public HudElement {
public:
    Message(ASprite* sprite, MenuManager::eText text, int x, int defaultAnimation);
    virtual void update(double elapsed);
    virtual ~Message();

private:
    AnimObject* anim;      // +88
    int x;                 // +92
    int defaultAnimation;  // +96
    int text;              // +100, MenuManager::eText stored as a word
    int timer;             // +104
    int animationId;       // +108
    int unknown112;
    unsigned char unobserved116[32];
    bool timedDisplay;     // +148
    bool untimed;          // +149
    bool unknown150;
};

Message::~Message()
{
    delete anim;
    anim = 0;
}

Message::Message(ASprite* sprite, MenuManager::eText text, int x, int defaultAnimation)
    : HudElement(sprite, -1, true), x(x), defaultAnimation(defaultAnimation), text(text), timer(-1)
{
    timedDisplay = false;
    untimed = false;
    unknown150 = false;
    animationId = -1;
    unknown112 = -1;
    anim = new (MESSAGE_SOURCE, 22, 1) AnimObject();
    anim->sprite = sprite;
    anim->SetAnim(animationId, 0);
}

class LevelObject {
public:
    virtual ~LevelObject();
};

class Checkpoint : public LevelObject {
public:
    Checkpoint();
    virtual ~Checkpoint();
};

class MiniMap {
public:
    void deregisterForMapTracking(LevelObject* object);
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unobserved0[156];
    MiniMap* miniMap;  // +156
};

class Shop : public Checkpoint {
public:
    Shop();
    virtual void Update(int elapsed);
    virtual ~Shop();

private:
    unsigned char unobserved4[92];
    bool unlocked;  // +96
};

Shop::~Shop()
{
    if (CHudManager::s_hudManager->miniMap)
        CHudManager::s_hudManager->miniMap->deregisterForMapTracking(this);
}

Shop::Shop()
{
    unlocked = false;
}
