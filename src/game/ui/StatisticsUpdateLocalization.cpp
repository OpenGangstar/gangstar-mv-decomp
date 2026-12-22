// Widgets::Statistics::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp.
// See src/game/rendering/WCH-LICENSE.txt.
//
// Miami reads the string manager and the achievement manager once, before
// the seven rows.

extern "C" int sprintf(char* buffer, const char* format, ...);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknown0[0x179e0];
    StringManager* stringManager;  // 0x179e0
};

class AchievementManager {
public:
    class Stat {
    public:
        const char* formatString(char* buffer) const;

        unsigned int flags;
        int value;
        int nameId;  // 8
    };

    const Stat* getStatFromID(int id) const;

    static AchievementManager* s_achievementManager;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(const char* name, const char* text, bool localize, bool html);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    unsigned char unknown4[16];
};

static const char statisticsEntryFormat[] = "widgetStatistics.anim.btnScroll.entry%d";
static const char emptyText[] = "";

namespace Widgets {

class Statistics : public MenuWidget {
public:
    void UpdateLocalization();

private:
    int firstRow;  // 20
    unsigned char unknown24[72];
    int statisticCount;      // 96
    int statisticIds[1];     // 100
};

void Statistics::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    const AchievementManager* achievements = AchievementManager::s_achievementManager;
    for (int row = 0; row < 7; ++row) {
        char name[128];
        int index = (row + firstRow) % (statisticCount + 4);
        if (index < 0)
            index += statisticCount + 4;
        if (index < statisticCount) {
            const AchievementManager::Stat* stat = achievements->getStatFromID(statisticIds[index]);
            sprintf(name, statisticsEntryFormat, row * 2);
            menu->setMenuFXText(name, strings->getString(stat->nameId), true, false);
            sprintf(name, statisticsEntryFormat, row * 2 + 1);
            char value[32];
            menu->setMenuFXText(name, stat->formatString(value), true, false);
        } else {
            sprintf(name, statisticsEntryFormat, row * 2);
            menu->setMenuFXText(name, emptyText, false, false);
            sprintf(name, statisticsEntryFormat, row * 2 + 1);
            menu->setMenuFXText(name, emptyText, false, false);
        }
    }
}

}  // namespace Widgets
