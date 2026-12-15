// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Background.cpp:74. See src/game/world/WCH-LICENSE.txt.
// Miami offsets: blackoutActive +88, blackoutElapsed +92.

class Background {
public:
    void update(double elapsed);

private:
    unsigned char unobserved0[88];
    bool blackoutActive;  // +88
    int blackoutElapsed;  // +92
};

void Background::update(double elapsed)
{
    if (blackoutActive) {
        blackoutElapsed += elapsed;
        if (blackoutElapsed > 250) {
            blackoutElapsed = 0;
            blackoutActive = false;
        }
    }
}
