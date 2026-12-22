// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::InvokeASCallback(character*, name, args, count) calls an
// ActionScript method on a sprite, or on the sprite parent (weak pointer at
// +60) of a non-sprite character. The sprite environment comes from vtable
// +88. The character is referenced for the duration of the call. The stack
// protector is on.

namespace gameswf {
class character;
void free_internal(void* pointer, unsigned int size);

// Tag-first 20-byte tu_string: byte 0 is the local length tag
// (-1 selects the heap buffer at +12, capacity at +8); a word follows at +16.
class tu_string {
public:
    tu_string(const char* text);
    tu_string(const tu_string& other);
    ~tu_string()
    {
        if (m_local.m_size == -1)
            free_internal(m_heap.m_buffer, m_heap.m_capacity);
    }

private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
    unsigned int m_flags;
};
}

namespace gameswf {
class as_value;
class as_object;
class as_environment;

class ref_counted {
public:
    void add_ref() const;
    void drop_ref();
};

template<class T> class weak_ptr {
public:
    T* get_ptr() const;
private:
    void* m_ptr;
    void* m_proxy;
};

tu_string call_method(as_environment* environment, as_object* object, const char* name,
                      const as_value* arguments, int argumentCount);
}

namespace {

// Partial Miami character vtable view relative to the address point.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const gameswf::character*, int);                         // +8
    void (*beforeEnvironment[19])();
    gameswf::as_environment* (*getEnvironment)(gameswf::character*);    // +88
};

inline const CharacterMethods& characterMethods(const gameswf::character* character)
{
    return **reinterpret_cast<const CharacterMethods* const*>(character);
}

class SpriteView {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void method40();
    virtual void method44();
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual gameswf::as_environment* getEnvironment();                  // +88
};

struct CharacterParentFields {
    unsigned char unknown0[60];
    gameswf::weak_ptr<gameswf::character> parent;                       // +60
};

class CharacterReference {
public:
    explicit CharacterReference(gameswf::character* character) : m_character(character)
    {
        reinterpret_cast<gameswf::ref_counted*>(m_character)->add_ref();
    }
    ~CharacterReference() { reinterpret_cast<gameswf::ref_counted*>(m_character)->drop_ref(); }

private:
    gameswf::character* m_character;
};

}

class RenderFX {
public:
    bool InvokeASCallback(gameswf::character* character, const char* callback,
                          const gameswf::as_value* arguments, int argumentCount);
};

bool RenderFX::InvokeASCallback(gameswf::character* character, const char* callback,
                                const gameswf::as_value* arguments, int argumentCount)
{
    if (!character)
        return false;
    gameswf::character* sprite = character;
    if (!characterMethods(character).is(character, 2)) {
        const gameswf::weak_ptr<gameswf::character>& parent =
            reinterpret_cast<const CharacterParentFields*>(character)->parent;
        if (!parent.get_ptr())
            return false;
        gameswf::character* parentCharacter = parent.get_ptr();
        if (!characterMethods(parentCharacter).is(parentCharacter, 2))
            return false;
        sprite = parent.get_ptr();
        if (!sprite)
            return false;
    }
    reinterpret_cast<gameswf::ref_counted*>(character)->add_ref();
    gameswf::call_method(reinterpret_cast<SpriteView*>(sprite)->getEnvironment(),
                         reinterpret_cast<gameswf::as_object*>(character), callback,
                         arguments, argumentCount);
    reinterpret_cast<gameswf::ref_counted*>(character)->drop_ref();
    return true;
}
