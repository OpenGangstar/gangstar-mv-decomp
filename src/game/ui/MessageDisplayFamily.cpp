// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:93, :202. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: defaultAnimation +96, timer +104, animationId +108,
// timedDisplay +148, untimed +149.

class Message {
public:
    void setAnim(int animation);
    void clearMessage(bool clearAnimation);
    bool isDisplayed();

private:
    unsigned char unobserved0[96];
    int defaultAnimation;  // +96
    unsigned char unobserved100[4];
    int timer;             // +104
    int animationId;       // +108
    unsigned char unobserved112[36];
    bool timedDisplay;     // +148
    bool untimed;          // +149
};

void Message::clearMessage(bool clearAnimation)
{
    setAnim(clearAnimation ? -1 : defaultAnimation);
    timedDisplay = false;
}

bool Message::isDisplayed()
{
    return (timedDisplay && !untimed && timer > 0) || animationId != -1;
}
