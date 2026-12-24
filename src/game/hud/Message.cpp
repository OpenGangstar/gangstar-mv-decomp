// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:77, :93, :99, :182, :202, :207 and the class
// shapes in src/game/hud/HudElement.h and src/game/ui/Message.h. See
// src/game/world/WCH-LICENSE.txt. Reconstructed from Miami retail assembly.
//
// Translation unit Game/HUD/Elements/Message.cpp (Message.cpp#3448), in
// retail address order. HudElement's three interface bases are IUpdatable
// at +0, IDrawable at +4 and ITouchable at +8; overriding their members
// makes GCC emit the retail non-virtual thunks (_ZThn4_). Message::update
// is the key function, so this file emits _ZTV7Message. MissionObjective's constructors
// (legacy-a) and inline destructor (char-mission) are folded in from the pool;
// its setMessage is the key function, so this file emits _ZTV16MissionObjective too. The
// destructor's `used` attribute dates from the time before setMessage was matched.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" char* strcpy(char* destination, const char* source);

class ASprite {
public:
    const int* GetAnimFrameBoundingRect(int animation, int frame) const;  // left, right, top, bottom
};

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    virtual void Update(int elapsed);  // slot 0
    void SetAnim(int animation, int frame);
    bool IsAnimOver(float elapsed);
    void Draw();
    void SetPosition(float x, float y, float z);
    void Restart();

    float x;  // +4
    float y;  // +8
private:
    unsigned char unknown12[28];
public:
    ASprite* sprite;  // +40
};

void* CustomAlloc(unsigned int size, const char* file, int line, int flags);

inline void* operator new(unsigned int size, const char* file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

#define MESSAGE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Message.cpp"

class MenuManager {
public:
    enum eText { TextNone = 0, TEXT_OBJECTIVE_PREFIX = 10, TextLast = 0x7fffffff };

    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
    int getTextWidth(eText slot) const;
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

// irr::core::vector2d<f32> / rect<f32> shapes for the touch region.
struct vector2df {
    float X;
    float Y;
};

struct HudTouchRegion {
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
    virtual HudTouchRegion getTouchRegion();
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

class Message : public HudElement {
public:
    Message(ASprite* sprite, MenuManager::eText slot, int messageAnimation, int defaultAnimation);
    virtual void update(double elapsed);
    virtual ~Message();
    virtual void draw2d() const;

    bool isDisplayed();
    void setTimer(int duration);
    void setAnim(int animation);
    void clearMessage(bool clearAnimation);
    void setMessage(int textId, int duration, MenuManager::eText slot);
    void setMessage(const char* text, int duration);

protected:
    AnimObject* anim;              // +88
    int messageAnimation;          // +92
    int defaultAnimation;          // +96
    MenuManager::eText textSlot;   // +100
    int timer;                     // +104
    int animationId;               // +108
    int textId;                    // +112
    char messageText[32];          // +116
    bool timedDisplay;             // +148
    bool untimed;                  // +149
    bool pendingMessage;           // +150
};

class MissionObjective : public Message {
public:
    MissionObjective(ASprite* sprite, MenuManager::eText slot, int messageAnimation, int defaultAnimation);
    __attribute__((used)) virtual ~MissionObjective() {}
    virtual void setMessage(int textId, int duration, MenuManager::eText slot);
};

bool Message::isDisplayed()
{
    return (timedDisplay && !untimed && timer > 0) || animationId != -1;
}

void Message::setTimer(int duration)
{
    if (duration == -1) {
        untimed = true;
    } else {
        timer = duration;
        untimed = false;
    }
}

void Message::setAnim(int value)
{
    animationId = value;
    anim->SetAnim(value, 0);
}

void Message::clearMessage(bool clearAnimation)
{
    setAnim(clearAnimation ? -1 : defaultAnimation);
    timedDisplay = false;
}

// Clears the message text slot first; a replacement message stays pending
// only when it differs from the one already shown.
void Message::setMessage(int id, int duration, MenuManager::eText slot)
{
    MenuManager::getInstance()->setText(textSlot, -1, 0);
    if (!timedDisplay || id == -1 || textId == id) {
        textId = id;
        setTimer(duration);
        textSlot = slot;
        if (textId != -1)
            setAnim(messageAnimation);
        else
            setAnim(-1);
    } else {
        textId = id;
        setTimer(duration);
        textSlot = slot;
        clearMessage(false);
        pendingMessage = true;
    }
}

void MissionObjective::setMessage(int id, int duration, MenuManager::eText text)
{
    MenuManager::getInstance()->setText(textSlot, id, 0);
    int width = MenuManager::getInstance()->getTextWidth(MenuManager::TEXT_OBJECTIVE_PREFIX);
    MenuManager::getInstance()->setText(textSlot, -1, 0);
    Message::setMessage(id, duration, text);
    const int* rect = anim->sprite->GetAnimFrameBoundingRect(animationId, 0);
    const unsigned int labelWidth = rect[1] - rect[0];
    const int offset = 100 - labelWidth;
    anim->SetPosition(static_cast<float>(offset + width), anim->y, 0.0f);
    anim->Restart();
}

void Message::setMessage(const char* text, int duration)
{
    strcpy(messageText, text);
    textId = -2;
    setTimer(duration);
    if (timedDisplay) {
        clearMessage(false);
        pendingMessage = true;
    } else if (textId != -1) {
        setAnim(messageAnimation);
    }
}

// The case without an animation stands last. As the first branch it would count as an early
// return for GCC, which changes the block order of the whole function.
void Message::update(double elapsed)
{
    if (ScriptManager::getInstance()->isInCinematic())
        clearMessage(true);

    if (timedDisplay) {
        if (!untimed) {
            timer = static_cast<int>(timer - elapsed);
            if (timer <= 0) {
                setAnim(defaultAnimation);
                timedDisplay = false;
            }
        }
    } else if (animationId != -1) {
        anim->Update(static_cast<int>(elapsed));
        if (animationId == messageAnimation) {
            if (anim->IsAnimOver(static_cast<float>(elapsed)) || animationId == -2) {
                if (textId == -2)
                    MenuManager::getInstance()->setText(textSlot, messageText, 0);
                else if (textId != -1)
                    MenuManager::getInstance()->setText(textSlot, textId, 0);
                timedDisplay = true;
            }
        } else if (defaultAnimation != 0) {
            if (textId == -2) {
                MenuManager::getInstance()->setText(textSlot, static_cast<const char*>(0), 0);
                textId = -1;
            } else if (textId != -1) {
                MenuManager::getInstance()->setText(textSlot, -1, 0);
            }
            if (anim->IsAnimOver(static_cast<float>(elapsed)) || animationId == -3)
                setAnim(-1);
            if (pendingMessage) {
                pendingMessage = false;
                if (textId != -1)
                    setAnim(messageAnimation);
                else
                    setAnim(-1);
            }
        }
    } else {
        MenuManager::getInstance()->setText(textSlot, -1, 0);
    }
}

void Message::draw2d() const
{
    if (animationId != -1 && textId != -1)
        anim->Draw();
}

Message::~Message()
{
    delete anim;
    anim = 0;
}

Message::Message(ASprite* sprite, MenuManager::eText slot, int messageAnimation, int defaultAnimation)
    : HudElement(sprite, -1, true), messageAnimation(messageAnimation),
      defaultAnimation(defaultAnimation), textSlot(slot), timer(-1)
{
    timedDisplay = false;
    untimed = false;
    pendingMessage = false;
    animationId = -1;
    textId = -1;
    anim = new (MESSAGE_SOURCE, 22, 1) AnimObject();
    anim->sprite = sprite;
    anim->SetAnim(animationId, 0);
}

MissionObjective::MissionObjective(ASprite* sprite, MenuManager::eText slot, int messageAnimation,
                                   int defaultAnimation)
    : Message(sprite, slot, messageAnimation, defaultAnimation)
{
}
