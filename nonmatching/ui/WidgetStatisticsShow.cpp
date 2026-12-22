// Widgets::Statistics::Show, reconstructed from Miami retail assembly.

namespace gameswf {
class character;
}

class RenderFX {
public:
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

class AchievementManager {
public:
    struct Stat {
        unsigned int flags;
    };

    const Stat* getStatFromID(int id) const;

    static AchievementManager* s_achievementManager;
    static int s_statCount;
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent();
    virtual void UpdateLocalization();  // +24

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    void* listener;                 // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

class Statistics : public MenuWidget {
public:
    virtual void Show();

private:
    int selected;  // +20
    unsigned char unobserved24[12];
    gameswf::character* list;  // +36
    unsigned char unobserved40[56];
    int visibleCount;     // +96
    int visibleStats[1];  // +100
};

void Statistics::Show()
{
    MenuWidget::Show();
    int statCount = AchievementManager::s_statCount;
    selected = 0;
    visibleCount = 0;
    if (statCount > 0) {
        AchievementManager* manager = AchievementManager::s_achievementManager;
        int i = 0;
        do {
            if (manager->getStatFromID(i)->flags & 1)
                visibleStats[visibleCount++] = i;
        } while (++i < statCount);
    }
    selected = visibleCount;
    UpdateLocalization();
    selected = visibleCount ? (selected + 1) % (visibleCount + 4) : 0;
    renderFX->GotoFrame(list, 0, true);
}

}  // namespace Widgets
