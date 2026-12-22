// SpyGauge::draw2d, reconstructed from Miami retail assembly.

class ASprite {
public:
    void PaintFrame(int frame, int x, int y, int flags) const;
};

class Player {
public:
    static Player* s_player;
};

class HudElement {
public:
    void draw2d() const;

protected:
    unsigned char unobserved0[12];
    unsigned int flags;  // +12
    unsigned char unobserved16[28];
    ASprite* sprite;     // +44
};

class SpyGauge : public HudElement {
public:
    void draw2d() const;

private:
    unsigned char unobserved48[56];
    int needleX;         // +104
    unsigned char unobserved108[28];
    int backgroundFrame;  // +136
    int frontFrame;       // +140
};

void SpyGauge::draw2d() const
{
    if (Player::s_player) {
        if (flags & 1) {
            HudElement::draw2d();
            sprite->PaintFrame(backgroundFrame, 0, 0, 0);
            sprite->PaintFrame(frontFrame, 0, 0, 0);
            sprite->PaintFrame(150, needleX, 0, 0);
        }
    }
}
