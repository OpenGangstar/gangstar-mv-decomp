// Reconstructed from Miami retail assembly; accessor names follow WCH
// src/game/input/TouchScreenIPhone.cpp. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. The four signed bounds at +472..+478 are observed
// in Miami.
class TouchScreenIPhone {
public:
    short getLeftBound() const;
    short getRightBound() const;
    short getTopBound() const;
    short getBottomBound() const;

private:
    unsigned char unknown0[472];
    short leftBound;   // +472
    short rightBound;  // +474
    short topBound;    // +476
    short bottomBound; // +478
};

short TouchScreenIPhone::getLeftBound() const
{
    return leftBound;
}

short TouchScreenIPhone::getRightBound() const
{
    return rightBound;
}

short TouchScreenIPhone::getTopBound() const
{
    return topBound;
}

short TouchScreenIPhone::getBottomBound() const
{
    return bottomBound;
}
