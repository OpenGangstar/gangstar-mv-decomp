// Reconstructed from Miami retail assembly.
// HudElement::setAlpha picks the element's draw alpha and tint for this
// frame: pressed elements (flag 0x20) draw translucent, blinking elements
// (0x10) flash a tint on bit 8 of the clock, fading elements ((flags & 6)
// == 4) fade out after a delay down to a floor (200 in the sniper and camera
// HUDs). The four corner colours become ASprite's global colour.

class Timer {
public:
    virtual void unknownTimerSlot0();
    virtual void unknownTimerSlot1();
    virtual void unknownTimerSlot2();
    virtual void unknownTimerSlot3();
    virtual unsigned int getTime();  // slot 4 (+16)
};

struct TimeSource {
    unsigned char unobserved0[32];
    Timer* timer;  // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    TimeSource* m_time;  // +0x179bc
};

struct SpriteColor {
    unsigned char blue;
    unsigned char green;
    unsigned char red;
    unsigned char alpha;

    void set(unsigned char a, unsigned char r, unsigned char g, unsigned char b)
    {
        alpha = a;
        blue = b;
        green = g;
        red = r;
    }
};

class ASprite {
public:
    static SpriteColor* s_global_color;
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    bool isInSniperHud() const;
    bool isInCameraHud() const;
};

class HudElement {
public:
    static int s_dt;

    void setAlpha() const;
    float getFadeSpeed() const { return 255.0f / (float)m_fadeDuration; }

    void setColors(unsigned char a, unsigned char r, unsigned char g, unsigned char b) const
    {
        m_colors[0].set(a, r, g, b);
        m_colors[1].set(a, r, g, b);
        m_colors[2].set(a, r, g, b);
        m_colors[3].set(a, r, g, b);
    }

    void* m_vtable;                     // +0
    unsigned char unobserved4[8];
    unsigned int m_flags;               // +12
    unsigned char unobserved16[36];
    int m_minAlpha;                     // +52
    unsigned int m_fadeDelay;           // +56
    int m_fadeDuration;                 // +60
    mutable unsigned int m_fadeTimer;   // +64
    mutable SpriteColor m_colors[4];    // +68
    mutable int m_alpha;                // +84
};

void HudElement::setAlpha() const
{
    unsigned int time = Application::GetInstance()->m_time->timer->getTime();
    if (m_flags & 0x20) {
        setColors(0xa0, 0xff, 0xff, 0xff);
    } else if (m_flags & 0x10) {
        if (time & 0x100) {
            m_alpha = 255;
            setColors(0xff, 0x33, 0xff, 0xff);
        } else {
            CHudManager* hud = CHudManager::s_hudManager;
            if (hud->isInSniperHud() || hud->isInCameraHud())
                m_alpha = 200;
            else
                m_alpha = m_minAlpha;
            setColors(m_alpha, 0xff, 0xff, 0xff);
        }
    } else if ((m_flags & 6) == 4) {
        if (m_fadeTimer < m_fadeDelay) {
            m_fadeTimer += s_dt;
            m_alpha = 255;
            return;
        }
        m_alpha = (int)((float)m_alpha - getFadeSpeed() * (float)s_dt);
        CHudManager* hud;
        if (m_minAlpha > 0 && ((hud = CHudManager::s_hudManager)->isInSniperHud() || hud->isInCameraHud())) {
            if (m_alpha <= 200)
                m_alpha = 200;
        } else if (m_alpha <= m_minAlpha) {
            m_alpha = m_minAlpha;
        }
        setColors(m_alpha, 0xff, 0xff, 0xff);
    } else {
        m_alpha = 255;
        return;
    }
    ASprite::s_global_color = m_colors;
}
