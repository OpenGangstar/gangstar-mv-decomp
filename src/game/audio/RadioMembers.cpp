// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/Radio.cpp:14. See src/game/world/WCH-LICENSE.txt.
// Partial non-polymorphic Miami view: the bodies call SwipeButton members
// directly, so no vtable or adjustment thunk is needed here. Miami field
// offsets are 28 bytes past WCH's (SwipeButton grew).

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class AnimObject {
public:
    void SetAnim(int animation);
    void Draw();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void lastRadioStation();
    void nextRadioStation();

    unsigned char unobserved0[556];
    int radioStation; // 556
    unsigned int flags; // 560: 32 custom playlist
};

class SwipeButton {
public:
    void draw2d() const;
    void processTouch(long touch);

protected:
    unsigned char unobserved0[12];
    unsigned int flags; // 12: 1 visible
    unsigned char unobserved16[28];
    ASprite* sprite; // 44
    unsigned char unobserved48[40];
    int swipeDirection; // 88
};

class Radio : public SwipeButton {
public:
    void show();
    void draw2d() const;
    void processTouch(long touch);

private:
    AnimObject* animation; // 92
    int stationAnimation; // 96
    int unknown100;
    int unknown104;
    int disabledFrame; // 108
    int mutedAnimation; // 112
    unsigned int radioFlags; // 116
};

void Radio::draw2d() const
{
    if (flags & 1) {
        if (radioFlags & 1) {
            sprite->PaintFrame(disabledFrame, 0, 0, 0);
        } else {
            SwipeButton::draw2d();
            animation->Draw();
        }
    }
}

void Radio::show()
{
    flags |= 1;
    if (!(SoundManager::getInstance()->flags & 0x20))
        animation->SetAnim(stationAnimation + SoundManager::getInstance()->radioStation);
    else
        animation->SetAnim(mutedAnimation);
}

void Radio::processTouch(long touch)
{
    if (!(flags & 1) || (radioFlags & 1))
        return;
    SwipeButton::processTouch(touch);
    if (swipeDirection == 1)
        SoundManager::getInstance()->lastRadioStation();
    else if (swipeDirection == 2)
        SoundManager::getInstance()->nextRadioStation();
    if (!(SoundManager::getInstance()->flags & 0x20))
        animation->SetAnim(stationAnimation + SoundManager::getInstance()->radioStation);
}
