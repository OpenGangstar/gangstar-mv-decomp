// Widgets::About::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1556
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami pages through the text ids [firstTextId, lastTextId), blanks URL
// lines and stamps version 3.1.6 into the "%v" token.

extern "C" {
char* strcpy(char* destination, const char* source);
char* strstr(const char* text, const char* token);
char* strcat(char* destination, const char* source);
int sprintf(char* buffer, const char* format, ...);
}

class StringManager {
public:
    const char* getString(int id) const;
    static bool isURL(const char* text);
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

namespace gameswf {
struct character;
}

class MenuManager {
public:
    static MenuManager* getInstance();
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool fit);
};

class RenderFX;
class MenuState;

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char aboutVersionToken[] = "%v";
static const char aboutVersionFormat[] = "%i.%i.%i";

class About : public MenuWidget {
public:
    virtual ~About();
    virtual void UpdateLocalization();

private:
    int page;                             // +20
    int unknown24;                        // +24
    int unknown28;                        // +28
    int unknown32;                        // +32
    int firstTextId;                      // +36
    int lastTextId;                       // +40
    gameswf::character* animation;        // +44
    gameswf::character* credits[12];      // +48
    int creditStates[12];                 // +96
    int unknown144;                       // +144
};

void About::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    MenuManager* menu = MenuManager::getInstance();
    for (int i = 0; i < 12; ++i) {
        char buffer[512];
        const int count = lastTextId - firstTextId;
        int index = (page + i) % count;
        if (index < 0)
            index += count;
        const char* text = strings->getString(firstTextId + index);
        if (StringManager::isURL(text)) {
            buffer[0] = 0;
        } else {
            creditStates[i] = 0;
            strcpy(buffer, text);
        }
        char* token = strstr(buffer, aboutVersionToken);
        if (token) {
            *token = 0;
            char version[16];
            sprintf(version, aboutVersionFormat, 3, 1, 6);
            strcat(buffer, version);
        }
        menu->setMenuFXText(credits[i], buffer, true, false);
    }
}

}  // namespace Widgets
