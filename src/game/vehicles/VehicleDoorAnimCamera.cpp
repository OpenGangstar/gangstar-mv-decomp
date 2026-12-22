// Reconstructed from Miami retail assembly.

namespace glitch { namespace scene { class ITimelineController; } }

struct TimelineController
{
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17();
    virtual void setLoop(int loop);
    int pad4;
    void (*callback)(glitch::scene::ITimelineController*, void*);
    void* userData;
};

struct AnimatedNode
{
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void setAnimation(int index);
    virtual void v13();
    virtual int getAnimationIndex(const char* name);
    virtual void v15(); virtual void v16();
    virtual TimelineController* getTimelineController();
};

class SoundManager
{
public:
    static SoundManager* getInstance();
    void playRadio(int station);
};

class CHudManager
{
public:
    static CHudManager* s_hudManager;
    void hide();
    void show();
};

class ScriptManager
{
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

void doorTransitionCallback(glitch::scene::ITimelineController*, void*);

class Vehicle
{
public:
    static bool s_radioOn;
    void setDoorAnim(const char* name, bool left);
    void onCameraEnter();

    char pad0[200];
    int m_radioStation;                 // 0xc8
    char pad1[0x120 - 0xcc];
    int m_defaultRadioStation;          // 0x120
    char pad2[0x14c - 0x124];
    int m_doorAnimLoop;                 // 0x14c
    char pad3[0x180 - 0x150];
    unsigned int m_flags;               // 0x180
    char pad4[0x28c - 0x184];
    AnimatedNode* m_leftDoorNode;       // 0x28c
    AnimatedNode* m_rightDoorNode;      // 0x290
    char pad5[0x3d0 - 0x294];
    int m_doorAnimIndex;                // 0x3d0
};

void Vehicle::setDoorAnim(const char* name, bool left)
{
    AnimatedNode* node = left ? m_leftDoorNode : m_rightDoorNode;
    if (!node)
        return;
    m_doorAnimIndex = node->getAnimationIndex(name);
    node->setAnimation(m_doorAnimIndex);
    TimelineController* ctrl = node->getTimelineController();
    if (!ctrl)
        return;
    ctrl->setLoop(m_doorAnimLoop);
    ctrl->userData = this;
    ctrl->callback = doorTransitionCallback;
}

void Vehicle::onCameraEnter()
{
    if (!s_radioOn)
        return;
    if (!(m_flags & 0x1000000))
    {
        SoundManager::getInstance()->playRadio(m_defaultRadioStation);
        m_flags |= 0x1000000;
    }
    else
    {
        SoundManager::getInstance()->playRadio(m_radioStation);
    }
    CHudManager* hud = CHudManager::s_hudManager;
    hud->hide();
    if (!ScriptManager::getInstance()->isInCinematic())
        hud->show();
}
