// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:267-285, 443-466, 505-565, 618-621,
// 947-961 and 1117-1121. See src/game/world/WCH-LICENSE.txt.
//
// Miami differences, all verified from retail assembly: RenderFX keeps the
// player at +56, root at +60, context at +64 and the event listener at +252;
// the character vtable slots move (registerDisplayCallback +340); edit-text characters are type 32 with the
// text string at +328; ResetFocus additionally clears a controller pointer;
// FindCharacters inlines gameswf::array::resize(0).

inline void* operator new(unsigned int, void* where) { return where; }

namespace gameswf {
class character;
struct render_state;

class ref_counted {
public:
    void add_ref() const;
    void drop_ref();
};

class as_object {
public:
    as_object* find_target(const char* path);
};

class root {
public:
    as_object* get_root_movie();
    void set_display_viewport(int x, int y, int width, int height);
    void begin_display();
    void display();
    void end_display();
};

class player {
public:
    root* get_root();
};

template<class T> class smart_ptr {
public:
    T* get() const { return m_ptr; }
    T* operator->() const { return m_ptr; }
    void set_ref(T* value);
private:
    T* m_ptr;
};

template<class T> struct array {
    T* elements;
    int size;
    int capacity;
    // gameswf container resize, specialized by the compiler for the
    // shrink-to-empty call: zero-initialise any elements up to the new size,
    // keep the buffer.
    void resize(int newSize)
    {
        int oldSize = size;
        for (int i = newSize; i < oldSize; ++i)
            (elements + i)->~T();
        for (int i = oldSize; i < newSize; ++i)
            new (elements + i) T();
        size = newSize;
    }
};

// Edit-text string storage (tag-first 16-byte tu_string): byte 0 is the
// local length tag (-1 selects the heap buffer at +12).
class tu_string {
public:
    const char* c_str() const
    {
        if (m_local.m_size != -1)
            return m_local.m_buffer;
        return m_heap.m_buffer;
    }
private:
    struct Local { signed char m_size; char m_buffer[15]; };
    struct Heap { char m_all_ones; int m_size; int m_capacity; char* m_buffer; };
    union {
        Local m_local;
        Heap m_heap;
    };
};
}

namespace {

// Partial Miami character vtable view; only the observed slots are named.
struct CharacterMethods {
    void (*firstMethods[2])();
    bool (*is)(const void*, int);                                         // +8
    void (*beforeSetPlayState[34])();
    void (*setPlayState)(gameswf::character*, int);                       // +148
    void (*beforeGotoFrame[45])();
    void (*gotoFrame)(gameswf::character*, int);                          // +332
    void (*beforeDisplayCallback)();
    void (*registerDisplayCallback)(gameswf::character*,
                                    void (*)(gameswf::render_state&, void*), void*); // +340
};

inline const CharacterMethods& characterMethods(const void* object)
{
    return **reinterpret_cast<const CharacterMethods* const*>(object);
}

struct EditTextStorage {
    unsigned char prefix[328];
    gameswf::tu_string text; // +328
};

// Root display-object view: flash root character at +16.
struct FlashCharacterRoot {
    unsigned char prefix[16];
    gameswf::character* flashRoot;
};

class DisplayRoot {
public:
    explicit DisplayRoot(gameswf::root* root) : root(root)
    {
        if (root)
            reinterpret_cast<gameswf::ref_counted*>(root)->add_ref();
    }
    ~DisplayRoot()
    {
        if (root)
            reinterpret_cast<gameswf::ref_counted*>(root)->drop_ref();
    }
    gameswf::root* get() const { return root; }

private:
    gameswf::root* root;
};

}

class RenderFX {
public:
    class SearchIndex {
    public:
        void Init(RenderFX& owner);
    };
    class EventListener {
    public:
        virtual void OnEvent(void* event) = 0;
        virtual void OnFSCommand(const char* command, const char* args) = 0;
    };
    // 40-byte controller record; Miami clears the pointer at +32 on reset.
    struct Controller {
        unsigned char unknown0[32];
        gameswf::smart_ptr<gameswf::character> focus; // +32
        unsigned char unknown36[4];
    };

    virtual ~RenderFX();

    void SetViewport(int x, int y, int width, int height);
    void BeginDisplay();
    void Render();
    void EndDisplay();
    void FSCommand(const char* command, const char* args);
    gameswf::character* Find(const char* name);
    gameswf::character* Find(const char* name, gameswf::character* parent);
    void ResetFocus(int index);
    void SetFocus(gameswf::character* character, int index);
    const gameswf::array<gameswf::character*>& FindCharacters(
        gameswf::character* parent, const char* name, int flags);
    bool RegisterDisplayCallback(gameswf::character* character,
                                 void (*callback)(gameswf::render_state&, void*), void* context);
    const char* GetText(gameswf::character* character);
    SearchIndex* GetSearchIndex();

private:
    void CollectCharacters(gameswf::character* parent, const char* name, int flags);

    gameswf::array<gameswf::character*> matches;      // +4
    bool unknown16;                                    // +16
    unsigned char unknown17[3];
    SearchIndex searchIndex;                           // +20
    unsigned char unknown21[35];
    gameswf::smart_ptr<gameswf::player> player;        // +56
    gameswf::smart_ptr<gameswf::root> root;            // +60
    gameswf::character* context;                       // +64
    unsigned char unknown68[20];
    Controller controllers[4];                         // +88
    unsigned char unknown248[4];
    EventListener* listener;                           // +252
};

void RenderFX::SetViewport(int x, int y, int width, int height)
{
    DisplayRoot root(player->get_root());
    root.get()->set_display_viewport(x, y, width, height);
}

void RenderFX::BeginDisplay()
{
    DisplayRoot root(player->get_root());
    root.get()->begin_display();
}

void RenderFX::Render()
{
    DisplayRoot root(player->get_root());
    root.get()->display();
}

void RenderFX::EndDisplay()
{
    DisplayRoot root(player->get_root());
    root.get()->end_display();
}

void RenderFX::FSCommand(const char* command, const char* args)
{
    EventListener* listener = this->listener;
    if (listener)
        listener->OnFSCommand(command, args);
}

gameswf::character* RenderFX::Find(const char* name)
{
    gameswf::character* result = Find(name, context);
    if (result)
        return result;

    result = Find(name, reinterpret_cast<FlashCharacterRoot*>(root.get())->flashRoot);
    if (result)
        return result;

    gameswf::as_object* target = root->get_root_movie()->find_target(name);
    if (target && characterMethods(target).is(target, 1))
        result = reinterpret_cast<gameswf::character*>(target);
    return result;
}

void RenderFX::ResetFocus(int index)
{
    SetFocus(static_cast<gameswf::character*>(0), index);
    controllers[index].focus.set_ref(0);
}

const gameswf::array<gameswf::character*>& RenderFX::FindCharacters(
    gameswf::character* parent, const char* name, int flags)
{
    matches.resize(0);
    CollectCharacters(parent, name, flags);
    return matches;
}

bool RenderFX::RegisterDisplayCallback(gameswf::character* character,
                                       void (*callback)(gameswf::render_state&, void*), void* context)
{
    if (!character)
        return false;
    characterMethods(character).registerDisplayCallback(character, callback, context);
    return true;
}

const char* RenderFX::GetText(gameswf::character* character)
{
    if (character && characterMethods(character).is(character, 32))
        return reinterpret_cast<const EditTextStorage*>(character)->text.c_str();
    return 0;
}

RenderFX::SearchIndex* RenderFX::GetSearchIndex()
{
    searchIndex.Init(*this);
    return &searchIndex;
}
