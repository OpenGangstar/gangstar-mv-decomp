// Cash.cpp: one source for the retail translation unit Cash.cpp
// (STT_FILE #3255, Game/HUD/Elements), verified in per-TU mode (miami_tu_v1). It merges the
// Cash bodies of the former units HudWidgetAccessors.cpp, CashAddVirtualButtonSetFrame.cpp,
// CashSetColor.cpp, CashGetColor.cpp, CashAlign.cpp, HudElementStructors.cpp and
// CashCtor.cpp, and the unintegrated legacy-b unit CashUpdate.cpp, on one class view.
// Functions appear in retail address order.
// The file also emits the draw2d non-virtual thunk, which is still verified in the legacy
// unit cash-draw2d-thunk.
//
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h and src/game/ui/Cash.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami's HUD cash element starts from HUD frame 66, takes its position and three layout
// values as arguments and uses fixed frames 65/76/77 with no icon; setColor switches to
// the other two money palettes. draw2d is declared first, so it is Cash's key function
// and this file emits the vtable; the constructors and destructors reach _ZTV4Cash through the GOT.

extern "C" unsigned int strlen(const char* text);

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

struct FrameRect {
    int left;
    int right;
};

class ASprite {
public:
    const FrameRect* GetFrameBoundingRect(int frame) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    int GetFrameWidth(int frame) const
    {
        return GetFrameBoundingRect(frame)->right - GetFrameBoundingRect(frame)->left;
    }
};

class StringManager {
public:
    const char* formatAmount(int amount, bool showSign, bool showCurrency) const;
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual unsigned int getTime(); // vtable +0x10
};

class Device {
private:
    unsigned char beforeTimer[32];

public:
    ITimer* timer;               // +32
};

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
    StringManager* GetStringManager() { return stringManager; }

private:
    unsigned char beforeDevice[0x179bc];

public:
    Device* device;              // +0x179bc

private:
    unsigned char beforeStrings[0x179e0 - 0x179c0];
    StringManager* stringManager; // +0x179e0
};

class Player {
public:
    static Player* s_player;

private:
    unsigned char beforeMoney[0x74c];

public:
    int money;                   // +0x74c
};

class Cash;

// Retail reads the manager again after a join but not after a call in the same extended block, so
// the pointer is constant.
class CHudManager {
public:
    static CHudManager* const s_hudManager;

private:
    unsigned char beforeCash[184];

public:
    Cash* cash;                  // +184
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

    void setAlpha() const;
    void resetAlpha() const;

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

// Side of the position on which the amount is drawn (one byte).
enum E_CASH_ALIGN { ECA_RIGHT = 0, ECA_LEFT = 1 };

class Cash : public HudElement {
public:
    Cash(ASprite* sprite, int x, int y, int layoutA, int layoutB, int layoutC);
    virtual void draw2d() const;
    virtual void update(double elapsed);
    virtual ~Cash();

    void SetPosition(int x, int y);
    void SetCash(int amount);
    int GetCash();
    void addCash(int amount);
    void setColor(int color);
    int getColor() const;
    void updateCounter(double elapsed);
    void AlignRight();
    void AlignLeft();
    void drawCash(int value, int& x, int y) const;

private:
    // Paints the icon and moves x past it, to the left or to the right.
    void drawIcon(int& x, E_CASH_ALIGN side) const
    {
        if (iconFrame != -1) {
            if (side == ECA_LEFT) {
                sprite->PaintFrame(iconFrame, x, positionY, 0);
                x = sprite->GetFrameWidth(iconFrame) + (x + 1);
            } else {
                // Negated before the addition: retail adds left - right.
                const int offset = -sprite->GetFrameWidth(iconFrame);
                x = x + 1 + offset;
                sprite->PaintFrame(iconFrame, x, positionY, 0);
            }
        }
    }

    void align(E_CASH_ALIGN side)
    {
        alignment = side;
        int width;
        int height;
        Application::GetInstance()->GetScreenDimensions(width, height);
        positionX = width - positionX;
    }

    // HudElement::frame (+48) is the palette frame; unknown52/56/60 hold the layout values.
    int displayed;          // +88
    int signFrame;          // +92
    int commaFrame;         // +96
    int periodFrame;        // +100
    int iconFrame;          // +104
    int positionX;          // +108
    int positionY;          // +112
    E_CASH_ALIGN alignment; // +116
    bool counting;          // +117
    unsigned int startTime; // +120
    unsigned int endTime;   // +124
    unsigned int counter;   // +128
    int delta;              // +132
    int step;               // +136
    bool changed;           // +140
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

void Cash::SetPosition(int x, int y)
{
    positionX = x;
    positionY = y;
}

void Cash::SetCash(int amount) { displayed = amount; }

int Cash::GetCash() { return displayed; }

void Cash::addCash(int amount)
{
    displayed += amount;
    changed = true;
}

void Cash::setColor(int color)
{
    switch (color) {
    case 0:
        frame = 66;
        signFrame = 65;
        commaFrame = 76;
        periodFrame = 77;
        iconFrame = -1;
        break;
    case 1:
        frame = 79;
        signFrame = 78;
        commaFrame = 89;
        periodFrame = 90;
        iconFrame = 91;
        break;
    case 2:
        frame = 93;
        signFrame = 92;
        commaFrame = 103;
        periodFrame = 104;
        iconFrame = 105;
        break;
    }
}

int Cash::getColor() const
{
    if (frame == 66)
        return 0;
    if (frame == 79)
        return 1;
    if (frame == 93)
        return 2;
    return 0;
}

// When the HUD cash widget reports a change, spreads the difference over the time from 3 to 4.5
// seconds from now, or extends a count that is already running. While it counts, the displayed
// amount moves one step per update towards the player's money, in the direction the widget's
// colour gives.
void Cash::updateCounter(double dt)
{
    Player* player = Player::s_player;
    const unsigned int now = Application::GetInstance()->device->timer->getTime();

    if (CHudManager::s_hudManager->cash->changed) {
        delta = CHudManager::s_hudManager->cash->GetCash();
        unsigned int duration;
        if (counting) {
            delta = delta - step * counter;
            if (now < startTime) {
                startTime = now + 3000;
                endTime = now + 4500;
                duration = 1500;
            } else {
                duration = endTime + 3000 - now;
                endTime += 3000;
            }
        } else {
            startTime = now + 3000;
            endTime = now + 4500;
            duration = 1500;
        }
        counting = true;
        step = static_cast<int>(delta / (duration / dt));
        if (step == 0)
            step = 1;
        counter = 0;
        CHudManager::s_hudManager->cash->changed = false;
    }

    if (counting && now >= endTime) {
        counting = false;
    } else if (counting) {
        if (now >= startTime && counter * step <= static_cast<unsigned int>(delta)) {
            if (CHudManager::s_hudManager->cash->getColor() == 1)
                displayed = (player->money - delta) + counter * step;
            else if (CHudManager::s_hudManager->cash->getColor() == 2)
                displayed = delta + player->money - step * counter;
            ++counter;
        }
    } else {
        CHudManager::s_hudManager->cash->SetCash(0);
        displayed = player->money;
    }
}

void Cash::update(double elapsed)
{
    if (Player::s_player)
        updateCounter(elapsed);
}

void Cash::AlignRight()
{
    align(ECA_RIGHT);
}

void Cash::AlignLeft()
{
    align(ECA_LEFT);
}

Cash::~Cash()
{
}

Cash::Cash(ASprite* sprite, int x, int y, int a, int b, int c)
    : HudElement(sprite, 66, true),
      displayed(0),
      signFrame(65),
      commaFrame(76),
      periodFrame(77),
      iconFrame(-1),
      positionX(x),
      positionY(y),
      alignment(ECA_LEFT),
      counting(false),
      changed(false)
{
    unknown56 = a;
    unknown60 = b;
    unknown52 = c;
}

// Turns the formatted amount into a list of glyph frames, then paints it from x, or up to x when
// the amount is right-aligned. A missing glyph moves x by 8 pixels.
void Cash::drawCash(int amount, int& x, int y) const
{
    const signed char* text = reinterpret_cast<const signed char*>(
        Application::GetInstance()->GetStringManager()->formatAmount(amount, false, true));
    int length = strlen(reinterpret_cast<const char*>(text));
    int frames[32];
    int frameCount = 0;
    int extraWidth = 0;

    for (int i = 0; i < length; ++i) {
        frames[frameCount] = -1;
        if (static_cast<unsigned char>(text[i] - '0') <= 9) {
            frames[frameCount++] = this->frame + (text[i] - '0');
        } else {
            switch (text[i]) {
            case '$':
                frames[frameCount++] = signFrame;
                extraWidth += sprite->GetFrameWidth(signFrame);
                break;
            case ',':
                frames[frameCount++] = commaFrame;
                extraWidth += sprite->GetFrameWidth(commaFrame);
                break;
            case '.':
                frames[frameCount++] = periodFrame;
                extraWidth += sprite->GetFrameWidth(periodFrame);
                break;
            case ' ':
                frames[frameCount++] = -1;
                extraWidth += 8;
                break;
            }
        }
    }

    if (!reinterpret_cast<const bool&>(alignment))
        x -= extraWidth;
    for (int i = 0; i < frameCount; ++i) {
        if (frames[i] != -1) {
            sprite->PaintFrame(frames[i], x, y, 0);
            x += sprite->GetFrameWidth(frames[i]);
        } else {
            x += 8;
        }
    }
}

void Cash::draw2d() const
{
    const bool visible = Player::s_player && (flags & 1);
    if (!visible)
        return;
    setAlpha();
    int x = positionX;
    if (alignment == ECA_RIGHT) {
        drawCash(displayed, x, positionY);
        drawIcon(x, ECA_RIGHT);
    } else {
        drawIcon(x, ECA_LEFT);
        drawCash(displayed, x, positionY);
    }
    resetAlpha();
}
