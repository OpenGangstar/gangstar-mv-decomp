// Background.cpp: one source for the retail translation unit Background.cpp (STT_FILE
// #3195), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the former
// BackgroundUpdate.cpp, BackgroundDraw2d.cpp and BackgroundDraw2dThunk.cpp units and the
// Background structors of HudElementStructors.cpp. Functions appear in retail address order.
// Background::update is the class's key function, so this TU emits the Background vtable.
//
// Adapted from WCH src/game/ui/Background.cpp:74,85 and src/game/hud/HudElement.h at
// 69988911f45f44aa0abe5305ed57be7161e1d984. Miami offsets: blackoutActive +88,
// blackoutElapsed +92.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 color and rectangle interfaces.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.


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

namespace glitch {
namespace core {

template<class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}  // namespace core

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& rectangle,
                         const core::rect<int>* clip);
};

}  // namespace video

class IDevice;

}  // namespace glitch

typedef char VerifyBackgroundDrawValues[
    sizeof(glitch::video::SColor) == 4 && sizeof(glitch::core::rect<int>) == 16 ? 1 : -1];

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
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
    virtual void update(double elapsed);
    virtual ~Background();
    virtual void draw2d() const;
    Background(ASprite* sprite, int frame);

private:
    bool blackoutActive;  // +88
    int blackoutElapsed;  // +92
};

void Background::update(double elapsed)
{
    if (blackoutActive) {
        blackoutElapsed += elapsed;
        if (blackoutElapsed > 250) {
            blackoutElapsed = 0;
            blackoutActive = false;
        }
    }
}

void Background::draw2d() const
{
    if (blackoutActive) {
        Application* application = Application::GetInstance();
        glitch::IDevice* device = *reinterpret_cast<glitch::IDevice* const*>(
            reinterpret_cast<const unsigned char*>(application) + 0x179bc);
        glitch::video::C2DDriver* driver = *reinterpret_cast<glitch::video::C2DDriver* const*>(
            reinterpret_cast<const unsigned char*>(device) + 20);
        int width, height;
        application->GetScreenDimensions(width, height);
        driver->draw2DRectangle(glitch::video::SColor(255, 0, 0, 0),
                               glitch::core::rect<int>(0, 0, width, height), 0);
    }
    HudElement::draw2d();
}

Background::~Background()
{
}

Background::Background(ASprite* sprite, int frame) : HudElement(sprite, frame, false)
{
    blackoutElapsed = 0;
    blackoutActive = false;
}
