// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/AnimatedButton.cpp, Message.cpp, SwipeButton.cpp and
// src/game/ui/AnimatedButton.cpp, Cash.cpp, SwipeButton.cpp and
// src/game/missions/Shop.cpp. See src/game/world/WCH-LICENSE.txt.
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

class Shop {
public:
    bool unlocked() const;
    bool triggered() const;
    int getId();

private:
    unsigned char unobserved0[4];
    unsigned short flags; // +4, bit 0 = unlocked
    unsigned char unobserved6[86];
    int id;               // +92
    bool isTriggered;     // +96
};

bool Shop::unlocked() const { return flags & 1; }

bool Shop::triggered() const { return isTriggered; }

int Shop::getId() { return id; }
