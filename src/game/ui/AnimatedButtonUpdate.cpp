// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp:74. See src/game/world/WCH-LICENSE.txt.
// Miami AnimObject::UpdateFrame takes the elapsed time as float.

class AnimObject {
public:
    void UpdateFrame(float elapsed);
};

class VirtualButton {
public:
    void update(double elapsed);
};

class AnimatedButton : public VirtualButton {
public:
    void update(double elapsed);

private:
    unsigned char unobserved0[92];
    AnimObject* animationObject;  // +92
};

void AnimatedButton::update(double elapsed)
{
    VirtualButton::update(elapsed);
    animationObject->UpdateFrame(elapsed);
}
