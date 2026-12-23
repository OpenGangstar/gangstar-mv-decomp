// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp, Message.cpp, SwipeButton.cpp and
// src/game/ui/AnimatedButton.cpp, Cash.cpp and SwipeButton.cpp. See src/game/world/WCH-LICENSE.txt.
// Only the Miami fields consumed here are laid out.

class AnimObject {
public:
    void SetAnim(int anim);
    void SetAnim(int anim, int frame);
};

class SwipeButton {
public:
    void processTouchRelease();
};

