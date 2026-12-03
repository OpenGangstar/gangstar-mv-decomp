// Adapted from WCH MenuState.cpp at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

extern "C" char* strcat(char* destination, const char* source);
extern "C" unsigned int strlen(const char* text);

namespace gameswf {
class character;
void free_internal(void* memory, unsigned int size);
}

namespace {
struct WeakCharacterProxy {
    int references;
    unsigned char alive;
};

struct WeakCharacterParent {
    WeakCharacterProxy* proxy;
    gameswf::character* target;

    gameswf::character* get()
    {
        if (target && !proxy->alive) {
            if (--proxy->references == 0)
                gameswf::free_internal(proxy, 0);
            proxy = 0;
            target = 0;
        }
        return target;
    }
};

// Tag-first string buffer access from the pinned WCH RetailSwfString.h.
// Miami constructors and native callers independently verify these offsets.
class CharacterName {
public:
    const char* c_str() const
    {
        return storage.local.tag == -1 ? storage.heap.buffer : storage.local.buffer;
    }

private:
    union {
        struct {
            signed char tag;
            char buffer[15];
        } local;
        struct {
            signed char tag;
            unsigned char beforeBuffer[11];
            const char* buffer;
        } heap;
    } storage;
};

struct CharacterPathFields {
    unsigned char beforeParent[60];
    WeakCharacterParent parent;
    CharacterName name;
};

inline CharacterPathFields& pathFields(gameswf::character* character)
{
    return *reinterpret_cast<CharacterPathFields*>(character);
}
}

class RenderFX {
public:
    class Event {
    public:
        const char* GetCharacterPath();

    private:
        gameswf::character* character;
        unsigned char eventPayload[33];
        // The WCH cache occupies 256 bytes; the Miami stack-backed event
        // producers have room for this extent at the observed offset 37.
        char characterPath[256];
    };
};

const char* RenderFX::Event::GetCharacterPath()
{
    if (!characterPath[0]) {
        gameswf::character* current = character;
        const char* names[32];
        int count = 0;
        while (current) {
            if (pathFields(current).name.c_str()[0])
                names[count++] = pathFields(current).name.c_str();
            current = pathFields(current).parent.get();
        }

        char* path = characterPath;
        path[0] = '\0';
        while (count > 0) {
            strcat(path, names[--count]);
            if (count > 0) {
                char* separator = path + strlen(path);
                separator[0] = '.';
                separator[1] = '\0';
            }
        }
    }
    return characterPath;
}

