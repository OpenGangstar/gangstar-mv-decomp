// Adapted from MIT-licensed WCH menufx.cpp:1721, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
extern "C" char* strstr(const char* text, const char* pattern);

namespace gameswf {

class character;

template <typename T>
struct array {
    void reserve(int capacity);

    T* elements;
    int size;
    int capacity;
};

}

namespace {

struct CharacterMethods {
    // Two entries precede the type test at the primary address point.
    void* beforeTypeTest[2];
    bool (*is)(const gameswf::character*, int type);
};

union CharacterName {
    struct {
        signed char lengthWithTerminator;
        char text[15];
    } local;
    struct {
        signed char heapTag;
        int lengthWithTerminator;
        int capacity;
        const char* text;
    } heap;

    int length() const
    {
        const int tag = local.lengthWithTerminator;
        if (tag != -1)
            return tag - 1;
        return heap.lengthWithTerminator - 1;
    }
};

struct CharacterView {
    const CharacterMethods* methods;
    unsigned char beforeName[64];
    CharacterName name;
    unsigned char beforeVisible[87];
    unsigned char visible;
};

struct SpriteView {
    unsigned char beforeChildren[184];
    gameswf::array<gameswf::character*> children;
    unsigned char beforeEnabled[54];
    unsigned char enabled;
};

}

class RenderFX {
public:
    void CollectCharacters(gameswf::character* character, const char* name, int flags);

private:
    unsigned char beforeMatches[4];
    gameswf::array<gameswf::character*> matches;
};

void RenderFX::CollectCharacters(gameswf::character* character, const char* name, int flags)
{
    const CharacterView& fields = *reinterpret_cast<const CharacterView*>(character);
    const SpriteView& sprite = *reinterpret_cast<const SpriteView*>(character);
    unsigned char visible = 1;
    if (flags & 1)
        visible = fields.visible;

    if (fields.methods->is(character, 2) && (flags & 2) && !sprite.enabled)
        return;
    if (!visible)
        return;

    if (!name || (fields.name.local.lengthWithTerminator == -1
                     ? strstr(fields.name.heap.text, name)
                     : strstr(fields.name.local.text, name))) {
        if ((flags & 4) && fields.name.length() == 0)
            goto collectChildren;

        const int newSize = matches.size + 1;
        if (newSize > matches.capacity)
            matches.reserve(newSize + (newSize >> 1));
        matches.elements[matches.size] = character;
        matches.size = newSize;
    }

collectChildren:
    if (fields.methods->is(character, 2)) {
        for (int i = 0; i < sprite.children.size; ++i)
            CollectCharacters(sprite.children.elements[i], name, flags);
    }
}
