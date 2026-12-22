// Reconstructed from Miami retail assembly.

// Bionic's rand() is lrand48().
extern "C" long lrand48();

static inline int rand()
{
    return (int)lrand48();
}

struct FlickerInterval
{
    int enabled;        // 0x00
    int offTime;        // 0x04
    int flicker;        // 0x08
    int onTime;         // 0x0c
};

extern FlickerInterval gFlickerIntervals[];

class Vehicle
{
public:
    struct LightNodeInfo
    {
        void SetVisible(bool first, bool second);
        void UpdateVisible(int dt, float health);

        char m_pad0[0x14];
        bool m_flickerOff;      // 0x14
        bool m_on;              // 0x15
        char m_pad16[2];
        int m_timer;            // 0x18
        int m_side;             // 0x1c
        int m_shift;            // 0x20
    };
};

void Vehicle::LightNodeInfo::UpdateVisible(int dt, float health)
{
    int index = (int)((1.0f - health) * 10.0f);
    const FlickerInterval& interval = gFlickerIntervals[index];
    if (!interval.enabled)
    {
        SetVisible(false, false);
        return;
    }
    if (!interval.flicker)
    {
        SetVisible(true, true);
        m_side = -1;
        return;
    }
    m_timer -= dt;
    if (m_timer < 0)
    {
        if (m_on)
        {
            m_timer = interval.onTime;
            m_flickerOff = !m_flickerOff;
        }
        else
        {
            m_timer = interval.offTime;
        }
        if (m_timer > 0)
            m_on = !m_on;
    }
    bool visible;
    if (m_on)
    {
        visible = true;
    }
    else if (m_flickerOff && ((m_timer >> m_shift) & 1))
    {
        visible = true;
        m_shift = rand() % 5 + 4;
    }
    else
    {
        visible = false;
    }
    if (m_side == -1)
        m_side = rand() % 2;
    if (m_side)
        SetVisible(visible, true);
    else
        SetVisible(true, visible);
}
