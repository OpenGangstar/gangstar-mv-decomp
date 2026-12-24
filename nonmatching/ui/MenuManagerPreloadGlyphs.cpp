// MenuManager::preloadGlyphs (Miami). It optionally clears the gameswf fonts.
// Unless glyph preloading is disabled it empties every text character, loads
// the per-language glyph text files listed in s_GlypOptimizerData into their
// fields, preloads the glyphs and resets the 23 menu texts. Names describe
// observed use only. The Gangstar WCH MenuManager.cpp gave the class context;
// WCH MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

extern "C" int sprintf(char* destination, const char* format, ...);

namespace gameswf {
class character {
public:
    virtual void slot0();
    virtual void slot1();
    virtual bool is(int type);   // vtable +8
};

class player_context;
}

namespace glf {
namespace ios {
enum openflag { OPENFLAG_MAX = 0x7fffffff };
}
}

namespace glitch {
namespace io {
class IReadFile {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size); // vtable +0xc
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual int getSize();       // vtable +0x30
};

class CGlfFileSystem {
public:
    static IReadFile* open(const char* path, glf::ios::openflag flags, bool* found);
};
}
}

struct CharacterArray {
    gameswf::character** data;
    int count;

    int size() const { return count; }
    gameswf::character* operator[](int index) const { return data[index]; }
};

struct FXRoot {
    unsigned char unknown0[16];
    gameswf::character* character; // +16
};

class RenderFX {
public:
    FXRoot* GetRoot() const;
    CharacterArray* FindCharacters(gameswf::character* parent, const char* name, int flags);
    void PreloadGlyphs(gameswf::character* root);
    static void ClearFonts(gameswf::player_context* context);
};

struct GlyphOptimizerEntry {
    const char* name;
    const char* suffix;
    const char* field;
};

class StringManager {
public:
    static const char* LANGUAGES[];

    unsigned int unknown0;
    int language;                // +4
};

class Application {
public:
    static Application* GetInstance();

private:
    unsigned char beforeStrings[0x179e0];

public:
    StringManager* stringManager; // +0x179e0
};

class MenuManager {
public:
    enum eText { TEXT_MAX = 0x7fffffff };
    static MenuManager* getInstance();
    static GlyphOptimizerEntry s_GlypOptimizerData[14];

    RenderFX* getMenuFX();
    bool setText(eText slot, int textId, int* arguments);
    void setMenuFXText(gameswf::character* character, const char* text, bool html, bool update);
    void setMenuFXText(const char* path, const char* text, bool html, bool update);
    void preloadGlyphs(bool clearFonts);

private:
    unsigned char before180[180];
    RenderFX* menuFX;            // +180
    unsigned char before472[288];
    bool glyphPreloadDisabled;   // +472
};

static const char emptyText[] = "";
static const char glyphPathFormat[] = "./%s.%s.%s.glyph";

void MenuManager::preloadGlyphs(bool clearFonts)
{
    const char* language = StringManager::LANGUAGES[Application::GetInstance()->stringManager->language];
    if (clearFonts)
        RenderFX::ClearFonts(0);
    if (glyphPreloadDisabled)
        return;

    RenderFX* fx = menuFX;
    CharacterArray* characters = fx->FindCharacters(
        MenuManager::getInstance()->getMenuFX()->GetRoot()->character, 0, 0);
    for (int i = 0; i < characters->size(); ++i) {
        if ((*characters)[i]->is(32))
            setMenuFXText((*characters)[i], emptyText, false, false);
    }

    char path[256];
    char contents[1028];
    for (int index = 0; index < 14; ++index) {
        const GlyphOptimizerEntry* entry = &s_GlypOptimizerData[index];
        sprintf(path, glyphPathFormat, entry->name, language, entry->suffix);
        bool found = true;
        glitch::io::IReadFile* file =
            glitch::io::CGlfFileSystem::open(path, static_cast<glf::ios::openflag>(0x801), &found);
        if (file) {
            const int size = file->getSize();
            file->read(contents, size);
            contents[size] = 0;
            setMenuFXText(entry->field, contents, false, false);
        }
    }
    menuFX->PreloadGlyphs(0);
    for (int i = 0; i < 23; ++i)
        setText(static_cast<eText>(i), -1, 0);
}
