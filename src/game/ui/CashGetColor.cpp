// Reconstructed from Miami retail assembly.
// Cash::getColor maps the stored palette frame (+48) back to a color index.

class Cash {
public:
    int getColor() const;

private:
    unsigned char unobserved0[48];
    int colorFrame;  // +48
};

int Cash::getColor() const
{
    if (colorFrame == 66)
        return 0;
    if (colorFrame == 79)
        return 1;
    if (colorFrame == 93)
        return 2;
    return 0;
}
