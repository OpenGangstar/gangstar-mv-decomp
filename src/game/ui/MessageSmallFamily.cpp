// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:77, :99. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: animation object +88, timer +104, animationId +108,
// state +112 (WCH unknown80), untimed +149.

class AnimObject {
public:
    void Draw();
};

class Message {
public:
    void setTimer(int duration);
    void draw2d() const;

private:
    unsigned char unobserved0[88];
    AnimObject* animationObject;  // +88
    unsigned char unobserved92[12];
    int timer;                    // +104
    int animationId;              // +108
    int unknown112;               // +112
    unsigned char unobserved116[33];
    bool untimed;                 // +149
};

void Message::setTimer(int duration)
{
    if (duration == -1) {
        untimed = true;
    } else {
        timer = duration;
        untimed = false;
    }
}

void Message::draw2d() const
{
    if (animationId != -1 && unknown112 != -1)
        animationObject->Draw();
}
