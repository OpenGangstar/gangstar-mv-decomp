// Adapted from WCH GSCarRepairMenu.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984
// (fade drawing), via the Miami GSCarRepairMenuDraw2d.cpp reconstruction.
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

typedef char VerifyRepairDrawValues[
    sizeof(glitch::video::SColor) == 4 && sizeof(glitch::core::rect<int>) == 16 ? 1 : -1];

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

// GS3DStuff::streamingDraw2d draws the streaming fade over the whole
// screen. Mode 2 is opaque black. Mode 1 fades in with the timer and mode 3
// fades out. The fade logic is the same as GSCarRepairMenu::draw2d, but
// reads the GS3DStuff streaming statics.
class GS3DStuff {
public:
    static void streamingDraw2d();

    static int s_streamingState;
    static int s_streamingTimer;
    static int s_streamingDuration;
};

void GS3DStuff::streamingDraw2d()
{
    int alpha;
    switch (s_streamingState) {
    case 2:
        alpha = 255;
        goto draw;
    case 3:
        alpha = (-255 * s_streamingTimer) / s_streamingDuration + 255;
        break;
    case 1:
        alpha = (255 * s_streamingTimer) / s_streamingDuration;
        break;
    default:
        return;
    }
    if (alpha <= 0)
        return;

draw:
    Application* application = Application::GetInstance();
    glitch::IDevice* device = *reinterpret_cast<glitch::IDevice* const*>(
        reinterpret_cast<const unsigned char*>(application) + 0x179bc);
    glitch::video::C2DDriver* driver = *reinterpret_cast<glitch::video::C2DDriver* const*>(
        reinterpret_cast<const unsigned char*>(device) + 20);
    int width, height;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
                           glitch::core::rect<int>(0, 0, width, height), 0);
}
