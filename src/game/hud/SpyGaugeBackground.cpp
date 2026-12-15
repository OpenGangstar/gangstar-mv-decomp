// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/SpyGauge.cpp:17-19. See src/game/world/WCH-LICENSE.txt.
// Miami stores the selected background frame at +136; the three candidate
// frames are at +144, +148 and +152.

class SpyGauge {
public:
    void useDriveWellBG();
    void useDriveBadBG();
    void useSpyBG();

private:
    unsigned char unobserved0[136];
    int fillFrame;      // +136
    unsigned char unobserved140[4];
    int driveWellFrame; // +144
    int driveBadFrame;  // +148
    int spyFrame;       // +152
};

void SpyGauge::useDriveWellBG() { fillFrame = driveWellFrame; }

void SpyGauge::useDriveBadBG() { fillFrame = driveBadFrame; }

void SpyGauge::useSpyBG() { fillFrame = spyFrame; }
