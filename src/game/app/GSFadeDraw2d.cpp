// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSFade.cpp:43. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. The Miami body computes the fade alpha and queries
// the screen dimensions, but no rectangle draw call remains in retail.
class StateMachine;

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class GSFade {
public:
    void draw2d(const StateMachine*);

private:
    const void* vtable;  // +0
    int fadeDirection;   // +4
    int duration;        // +8
    int elapsed;         // +12
};

void GSFade::draw2d(const StateMachine*)
{
    int alpha;
    if (fadeDirection == 1)
        alpha = elapsed * 255 / duration;
    else
        alpha = 255 - elapsed * 255 / duration;
    if (alpha > 0) {
        int width, height;
        Application::GetInstance()->GetScreenDimensions(width, height);
    }
}
