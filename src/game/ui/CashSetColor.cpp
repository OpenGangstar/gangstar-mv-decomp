// Reconstructed from Miami retail assembly.
// Cash::setColor selects the sprite frames for the three money colors.

class Cash {
public:
    void setColor(int color);

private:
    unsigned char unobserved0[48];
    int colorFrame;  // +48
    unsigned char unobserved52[40];
    int digitFrames[4];  // +92
};

void Cash::setColor(int color)
{
    switch (color) {
    case 0:
        colorFrame = 66;
        digitFrames[0] = 65;
        digitFrames[1] = 76;
        digitFrames[2] = 77;
        digitFrames[3] = -1;
        break;
    case 1:
        colorFrame = 79;
        digitFrames[0] = 78;
        digitFrames[1] = 89;
        digitFrames[2] = 90;
        digitFrames[3] = 91;
        break;
    case 2:
        colorFrame = 93;
        digitFrames[0] = 92;
        digitFrames[1] = 103;
        digitFrames[2] = 104;
        digitFrames[3] = 105;
        break;
    }
}
