// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp. Its MIT notice is retained in WCH-LICENSE.txt.

extern "C" int sprintf(char*, const char*, ...);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(const char* path, const char* text, bool update, bool option);
};

namespace gameswf {
class as_value;
class character;
}

class RenderFX {
public:
    struct Event;
    void SetVisible(const char* path, bool visible);
    void GotoFrame(const char* path, const char* frame, bool play);
    void InvokeASCallback(const char* path, const char* callback,
                          const gameswf::as_value* arguments, int argumentCount);
};

class MenuState;

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

class AchievementManager {
public:
    struct Achievement {
        unsigned char unknownPrefix[12];
        int descriptionId;
        int titleId;
        unsigned int flags;
        unsigned char unknownTail[4];
    };

    static AchievementManager* s_achievementManager;
    const Achievement* getAchievementFromID(int id) const;
};

namespace Widgets {

class Achievements : public MenuWidget {
public:
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int firstEntry;
    unsigned char unknownFields[20];
    int achievementIds[24];
    int achievementCount;
};

}

static const char rowTitlePath[] = "widgetAchievements.content.anim.btnScroll.entry%d.txtTitle";
static const char rowDescriptionPath[] = "widgetAchievements.content.anim.btnScroll.entry%d.txtDescription";
static const char rowIconPath[] = "widgetAchievements.content.anim.btnScroll.entry%d.icon";
static const char completedDescription[] = "<font color=\"#FFFF99\">%s</font>";
static const char unlockedFrame[] = "unlock";
static const char entryPath[] = "widgetAchievements.content.anim.btnScroll.entry%d";
static const char layoutCallback[] = "updateLayout";
static const char lockedFrame[] = "lock";
static const char emptyText[] = "";

void Widgets::Achievements::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    AchievementManager* achievements = AchievementManager::s_achievementManager;
    char path[128];
    char description[512];

    for (int row = 0; row < 4; ++row) {
        int index = (firstEntry + row) % (achievementCount + 2);
        if (index < 0)
            index += achievementCount + 2;

        if (index < achievementCount) {
            const AchievementManager::Achievement* entry =
                achievements->getAchievementFromID(achievementIds[index]);
            sprintf(path, rowTitlePath, row);
            menu->setMenuFXText(path, strings->getString(entry->titleId), true, false);

            sprintf(path, rowDescriptionPath, row);
            if (entry->flags & 2u) {
                sprintf(description, completedDescription, strings->getString(entry->descriptionId));
                menu->setMenuFXText(path, description, true, false);
            } else {
                menu->setMenuFXText(path, strings->getString(entry->descriptionId), true, false);
            }

            sprintf(path, rowIconPath, row);
            renderFX->SetVisible(path, true);
            renderFX->GotoFrame(path, entry->flags & 2u ? unlockedFrame : lockedFrame, false);
            sprintf(path, entryPath, row);
            renderFX->InvokeASCallback(path, layoutCallback, 0, 0);
        } else {
            sprintf(path, rowTitlePath, row);
            menu->setMenuFXText(path, emptyText, false, false);
            sprintf(path, rowDescriptionPath, row);
            menu->setMenuFXText(path, emptyText, false, false);
            sprintf(path, rowIconPath, row);
            renderFX->SetVisible(path, false);
        }
    }
}
