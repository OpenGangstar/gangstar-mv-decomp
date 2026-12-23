// AnimObject.cpp: Miami translation unit (retail file symbol index 15798).
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/AnimObject.cpp, AnimObject.h and ../core/ASprite.h.
// License retained in ../rendering/WCH-LICENSE.txt.
// Partial storage view: the Miami instructions establish the accessed words;
// unused fields and the complete class API are not established.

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

extern "C" float fmodf(float value, float divisor);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

struct SpriteBounds {
    int left, right, top, bottom;
};

class ASprite {
public:
    int GetAnimDuration(int animation);
    int GetAFrame(int animation, int frame);
    const SpriteBounds& GetAnimFrameBoundingRect(int animation, int frame) const;
    void PaintAFrame(int animation, int frame, int x, int y, int flags) const;
};

// Update is AnimObject's only virtual (and its key function), so the
// destructor is not virtual and there is no deleting destructor.
class AnimObject {
public:
    AnimObject();
    ~AnimObject();
    virtual void Update(int elapsed);

    void Load();
    void Unload();
    void Reset();
    void Restart();
    void SetPosition(float px, float py, float pz);
    void ChangeAnim(int id);
    void SetAnim(int id);
    void SetAnim(int id, int limit);
    bool IsAnimOver(float elapsed);
    SpriteBounds GetCurrentBoundingRect();
    void Draw();
    void UpdateFrame(float elapsed);

private:
    float x;          // +4
    float y;          // +8
    float z;          // +12
    int animation;    // +16
    float frame;      // +20
    int frameLimit;   // +24
    float speed;      // +28
    bool unknown32;   // +32
    float frameStep;  // +36
    ASprite* sprite;  // +40
};

float FSelect(float value, float positive, float negative)
{
    float result;
    if (value >= 0.0f)
        result = positive;
    else
        result = negative;
    return result;
}

float PlayPolicy_Onetime(float, float, float end)
{
    return end;
}

void AnimObject::Unload()
{
    sprite = 0;
}

void AnimObject::Load()
{
    Unload();
}

void AnimObject::Reset()
{
    x = 0.0f;
    y = 0.0f;
    z = 0.0f;
    animation = -1;
    frame = 0.0f;
    frameLimit = 0;
    speed = 1.0f;
    unknown32 = false;
}

AnimObject::AnimObject() : sprite(0)
{
    Reset();
    frameStep = 0.5f;
}

AnimObject::~AnimObject()
{
    Unload();
}

void AnimObject::SetPosition(float px, float py, float pz)
{
    x = px;
    y = py;
    z = pz;
}

void AnimObject::ChangeAnim(int id)
{
    animation = id;
}

void AnimObject::Restart()
{
    frame = 0.0f;
}

void AnimObject::SetAnim(int id)
{
    if (id == animation) {
        if (id >= 0)
            return;
    }
    ChangeAnim(id);
    Restart();
    frameLimit = 0x00ffffff;
}

void AnimObject::SetAnim(int id, int limit)
{
    SetAnim(id);
    frameLimit = limit;
}

bool AnimObject::IsAnimOver(float elapsed)
{
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    if (duration <= 1.0f)
        return false;
    float next = (elapsed / 50.0f) * speed + frame;
    if (speed < 0.0f && next <= 0.0f)
        return true;
    if (speed > 0.0f) {
        bool over = next >= duration;
        return over;
    }
    return false;
}

// Miami returns a zeroed rectangle when there is no sprite and copies the
// sprite rectangle with memmove.
SpriteBounds AnimObject::GetCurrentBoundingRect()
{
    SpriteBounds bounds;
    if (sprite) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        memmove(&bounds, &sprite->GetAnimFrameBoundingRect(animation, animationFrame), sizeof(bounds));
    } else {
        bounds.left = 0;
        bounds.right = 0;
        bounds.top = 0;
        bounds.bottom = 0;
    }
    return bounds;
}

void AnimObject::Draw()
{
    if (sprite && animation >= 0) {
        int animationFrame = sprite->GetAFrame(animation, static_cast<int>(frame));
        int px = static_cast<int>(x);
        int py = static_cast<int>(y);
        sprite->PaintAFrame(animation, animationFrame, px, py, 0);
    }
}

float PlayPolicy_Loop(float start, float end, float next)
{
    float duration = end - start;
    if (next >= 0.0f)
        return fmodf(next, duration);
    float wrapped = fmodf(next + duration, duration);
    return wrapped + FSelect(wrapped, 0.0f, duration);
}

void AnimObject::UpdateFrame(float elapsed)
{
    if (!sprite || animation < 0)
        return;
    float duration = static_cast<float>(sprite->GetAnimDuration(animation));
    float next = (elapsed / 50.0f) * speed + frame;
    if (frameLimit)
        frame = PlayPolicy_Loop(0.0f, duration, next);
    else
        frame = PlayPolicy_Onetime(0.0f, duration, next);
    if (duration <= frame)
        frame = duration - 1.0f;
    else if (frame < 0.0f)
        frame = 0.0f;
}

// Miami forwards elapsed time as float to the float overload.
void AnimObject::Update(int elapsed)
{
    UpdateFrame(static_cast<float>(elapsed));
}
