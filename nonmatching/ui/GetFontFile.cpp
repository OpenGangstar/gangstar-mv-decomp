// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp (get_fontfile). WCH MIT notice retained in
// src/game/rendering/WCH-LICENSE.txt.
// Miami checks the gameswf player weak pointer inline. For "fontall" it
// clears the player setting and returns the first fontall.ttf it can open.
// Other fonts set it and use StringManager's font name. The second path is two
// adjacent literals joined together, as retail stores it. Names describe
// observed use only. Unnamed vtable slots are placeholders.

extern "C" {
struct FILE;
char* strcpy(char* destination, const char* source);
int strcmp(const char* left, const char* right);
int sprintf(char* destination, const char* format, ...);
FILE* fopen(const char* path, const char* mode);
int fclose(FILE* file);
}

char* StrToLower(char* text);

namespace gameswf {
void free_internal(void* pointer, unsigned int size);

struct weak_proxy {
    int refCount;
    bool alive;

    void dropRef()
    {
        if (--refCount == 0)
            free_internal(this, 0);
    }
};

template<class T> struct weak_ptr {
    weak_proxy* proxy;
    T* pointer;

    void check_proxy()
    {
        if (pointer && __builtin_expect(!proxy->alive, 0)) {
            proxy->dropRef();
            proxy = 0;
            pointer = 0;
        }
    }

    T* operator->()
    {
        check_proxy();
        return pointer;
    }
};
}

struct FontSettings {
    unsigned char unknown0[8];
    bool enabled;                // +8
};

struct PlayerContext {
    unsigned char unknown0[12];
    FontSettings* settings;      // +12
};

struct FontPlayer {
    unsigned char unknown0[172];
    PlayerContext* context;      // +172
};

struct FontRoot {
    unsigned char unknown0[200];
    gameswf::weak_ptr<FontPlayer> player; // +200
};

class RenderFX {
public:
    FontRoot* GetRoot() const;
};

class MenuManager {
public:
    static MenuManager* getInstance();
    RenderFX* getMenuFX();
};

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual const char* getResourcesPath(); // vtable +0xc
};

class StringManager {
public:
    const char* getFontName() const;
};

class Application {
public:
    static Application* GetInstance();

private:
    unsigned char beforeStrings[0x179e0];

public:
    StringManager* stringManager; // +0x179e0
};

static const char requestedFontFormat[] = "%s%s.ttf";
static const char fontAllName[] = "fontall";
static const char localFontAllPath[] = "./fontall.ttf";
static const char readBinaryMode[] = "rb";
static const char documentsFontAllPath[] = "../Documents/fontall.ttf" "../../Documents/fontall.ttf";
static const char fontFileFormat[] = "%s%s";

bool get_fontfile(const char* name, bool, bool, char* destination, int)
{
    char lowerName[256];
    strcpy(lowerName, name);
    const char* resourcesPath = FileSystemBase::s_fileSystemBase->getResourcesPath();
    sprintf(destination, requestedFontFormat, resourcesPath, StrToLower(lowerName));
    FontRoot* root = MenuManager::getInstance()->getMenuFX()->GetRoot();

    if (strcmp(name, fontAllName) == 0) {
        if (root)
            root->player->context->settings->enabled = false;
        const char* path = localFontAllPath;
        FILE* file = fopen(path, readBinaryMode);
        if (!file) {
            path = documentsFontAllPath;
            file = fopen(path, readBinaryMode);
            if (!file)
                return false;
        }
        fclose(file);
        strcpy(destination, path);
        return true;
    }

    if (root)
        root->player->context->settings->enabled = true;
    sprintf(destination, fontFileFormat, resourcesPath,
            Application::GetInstance()->stringManager->getFontName());
    return true;
}
