// WantedMeter.cpp: one source for the retail translation unit WantedMeter.cpp
// (STT_FILE #3854, Game/HUD/Elements), verified in per-TU mode (miami_tu_v1). It merges the
// former units WantedMeter.cpp (update) and WantedMeterDestructors.cpp on one class view.
// Functions appear in retail address order.
// Not reconstructed here yet: the static initializer. draw2d reads the level through an
// inline getter; that is what gives retail's loop comparison operand order.
// Not reconstructed here yet: draw2d, a near match
//
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/HudElement.h, WantedMeter.h and src/game/missions/WantedMeter.cpp:64-95. See
// src/game/world/WCH-LICENSE.txt. Miami's meter owns five AnimObject stars starting at +88,
// selects the alternate animation block from the meter byte at +112 and passes the elapsed time to AnimObject::UpdateFrame(float).
// draw2d is the key function, so this file emits _ZTV11WantedMeter (an uncredited extra);
// the constructors and destructors reach it through the GOT.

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

class ASprite;

class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    void SetAnim(int animation);
    void Draw();
    void UpdateFrame(float elapsed);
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

#define WANTED_METER_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\WantedMeter.cpp"

// Sprite tables are unaligned, so their halfwords are read bytewise.
struct SpriteFrame {
    unsigned char unknown0[20];
    short firstFModule;  // +20
} __attribute__((packed));

struct SpriteFModule {
    unsigned short module;  // +0
    short x;                // +2
    short y;                // +4
} __attribute__((packed));

struct SpriteModule {
    unsigned char unknown0[6];
    short width;   // +6
    short height;  // +8
} __attribute__((packed));

class ASprite {
public:
    int GetFrameFromAFrame(int animation, int aframe) const;
    const SpriteFrame* GetFrame(int frame) const;
    const SpriteFModule* GetFModule(int fmodule) const;
    const SpriteModule* GetModule(int module) const;
};

class ASprite;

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

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    int getWantedLevel() const { return wantedLevel; }

private:
    int unknown0;
    int wantedLevel;  // +4
};

class WantedMeter : public HudElement {
public:
    WantedMeter(ASprite* sprite, int animation);
    virtual void draw2d() const;
    virtual void update(double elapsed);
    virtual ~WantedMeter();

private:
    AnimObject* stars[5];  // +88
    int unknown108;
    bool alternate;        // +112
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

void WantedMeter::draw2d() const
{
    if (!(flags & 1))
        return;

    const int level = WantedLevelManager::getInstance()->getWantedLevel();
    for (int i = 0; i < level; ++i)
        stars[i]->Draw();
}

void WantedMeter::update(double elapsed)
{
    if (!(flags & 1))
        return;

    int firstAnimation = frame;
    if (alternate)
        firstAnimation += 5;

    for (int i = 0; i < 5; ++i) {
        stars[i]->SetAnim(firstAnimation + i);
        stars[i]->UpdateFrame(static_cast<float>(elapsed));
    }
}

WantedMeter::~WantedMeter()
{
    for (int i = 0; i < 5; ++i) {
        delete stars[i];
    }
}

WantedMeter::WantedMeter(ASprite* sprite, int animation)
    : HudElement(sprite, animation, true), unknown108(0), alternate(false)
{
    for (int i = 0; i < 5; ++i) {
        stars[i] = new (WANTED_METER_SOURCE, 27, 1) AnimObject();
        stars[i]->sprite = sprite;
        stars[i]->SetAnim(animation + i);
    }

    int frameIndex = this->sprite->GetFrameFromAFrame(animation, 0);
    const SpriteFrame* frameData = this->sprite->GetFrame(frameIndex);
    const SpriteFModule* first = this->sprite->GetFModule(frameData->firstFModule);
    frameIndex = this->sprite->GetFrameFromAFrame(animation + 4, 0);
    frameData = this->sprite->GetFrame(frameIndex);
    const SpriteFModule* last = this->sprite->GetFModule(frameData->firstFModule);
    const SpriteModule* module = this->sprite->GetModule(last->module);
    touchRegion = HudTouchRegion(vector2df(first->x, first->y),
                                 dimension2df(last->x + module->width - first->x, module->height));
}
