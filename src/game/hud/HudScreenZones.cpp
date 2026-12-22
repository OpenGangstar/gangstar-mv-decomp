// Reconstructed from Miami retail assembly.
// HudScreen::setupScreenZones centres an inner and an outer touch zone on
// the screen (25%/50% and 50%/75% of the half extents) and formats two
// debug strings whose output is discarded in the retail build.

extern "C" int sprintf(char* buffer, const char* format, ...);

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

struct ScreenPoint {
    int X;
    int Y;
};

struct ScreenRect {
    ScreenPoint UpperLeftCorner;
    ScreenPoint LowerRightCorner;
};

#define HUD_DEBUG_PRINTF(...)                 \
    do {                                      \
        char* text = new char[100];           \
        sprintf(text, __VA_ARGS__);           \
        delete text;                          \
    } while (0)

class HudScreen {
public:
    void setupScreenZones();

    unsigned char unobserved0[116];
    ScreenRect m_innerZone;  // +116
    ScreenRect m_outerZone;  // +132
};

void HudScreen::setupScreenZones()
{
    int width;
    int height;
    Application::GetInstance()->GetScreenDimensions(width, height);
    int centerX = width >> 1;
    int centerY = height >> 1;

    m_innerZone.UpperLeftCorner.X = (int)((float)centerX - (float)(centerX * 25) * 0.01f);
    m_innerZone.UpperLeftCorner.Y = (int)((float)centerY - (float)(centerY * 50) * 0.01f);
    m_innerZone.LowerRightCorner.X = (int)((float)centerX + (float)(centerX * 25) * 0.01f);
    m_innerZone.LowerRightCorner.Y = (int)((float)centerY + (float)(centerY * 50) * 0.01f);

    m_outerZone.UpperLeftCorner.X = (int)((float)centerX - (float)(centerX * 50) * 0.01f);
    m_outerZone.UpperLeftCorner.Y = (int)((float)centerY - (float)(centerY * 75) * 0.01f);
    m_outerZone.LowerRightCorner.X = (int)((float)centerX + (float)(centerX * 50) * 0.01f);
    m_outerZone.LowerRightCorner.Y = (int)((float)centerY + (float)(centerY * 75) * 0.01f);

    HUD_DEBUG_PRINTF("--SW--%d----SH--%d--", centerX, centerY);
    HUD_DEBUG_PRINTF("--m_innerZone.UpperLeftCorner.X--%d----m_innerZone.UpperLeftCorner.Y--%d--",
                     m_innerZone.UpperLeftCorner.X, m_innerZone.UpperLeftCorner.Y);
}
