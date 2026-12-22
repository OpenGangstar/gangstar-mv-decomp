// Reconstructed from Miami retail assembly.

class LevelObject
{
public:
    void showHighlight(int color);
};

class Character
{
public:
    virtual void characterVirtual();
};

class PlayerBase
{
public:
    virtual void playerBaseVirtual();
};

class Player : public PlayerBase, public Character
{
public:
    static Player* s_player;
};

class CHudManager
{
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
};

class TrailMgr
{
public:
    void SetSegmentWidth(float width);
};

class GS3DStuff
{
public:
    static TrailMgr* GetTrailMgr();
};

class StoryManager
{
public:
    static StoryManager* getInstance();

    unsigned int m_flags;
};

class ScriptManager
{
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class MenuManager
{
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
    void showTutorial();
};

class Vehicle : public LevelObject
{
public:
    void startDriving();

    unsigned int m_x0;
    unsigned short m_flags4;            // 0x04
    char m_pad06[0xf8 - 0x06];
    unsigned int m_trailWidth;          // 0xf8
    char m_padfc[0x180 - 0xfc];
    unsigned int m_flags180;            // 0x180
    char m_pad184[0x1d8 - 0x184];
    int m_x1d8;                         // 0x1d8
    char m_pad1dc[0x1e0 - 0x1dc];
    int m_x1e0;                         // 0x1e0
    int m_x1e4;                         // 0x1e4
    bool m_x1e8;                        // 0x1e8
    char m_pad1e9[0x225 - 0x1e9];
    bool m_x225;                        // 0x225
    char m_pad226[0x264 - 0x226];
    float m_x264;                       // 0x264
    char m_pad268[0x280 - 0x268];
    Character* m_driver;                // 0x280
};

class Moto : public Vehicle
{
public:
    static bool s_motoTutorial;
    void startDriving();
};

void Vehicle::startDriving()
{
    Character* driver = m_driver;
    if (Player::s_player == driver)
    {
        m_flags4 &= ~4;
        m_x1e4 = 1;
        m_x1e0 = m_x1d8;
        m_x1e8 = true;
    }
    if (m_flags180 & 0x10000)
    {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
    m_flags180 |= 0x10;
    m_x225 = false;
    m_x264 = 0.0f;
    GS3DStuff::GetTrailMgr()->SetSegmentWidth((float)m_trailWidth);
}

void Moto::startDriving()
{
    Vehicle::startDriving();
    if ((StoryManager::getInstance()->m_flags & 1) && !s_motoTutorial
        && !ScriptManager::getInstance()->isInCinematic() && Player::s_player == m_driver)
    {
        s_motoTutorial = true;
        MenuManager::getInstance()->setTutorialIds(0x30a3, 0x30a4);
        if (MenuManager::getInstance()->getDepth() > 0)
            MenuManager::getInstance()->popAll(false);
        MenuManager::getInstance()->showTutorial();
    }
}
