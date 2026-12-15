// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp:899-1115. See src/game/world/WCH-LICENSE.txt.
// Find(name, parent) is reconstructed from Miami retail assembly: Miami
// replaces WCH's path-component walk with the depth-search helper.
//
// Every wrapper resolves a character by name through RenderFX::Find and
// forwards to the character overload.

namespace gameswf {
class character;
struct render_state;
template<class T> class smart_ptr {
public:
    void set_ref(T* value);
private:
    T* m_ptr;
};
}

class RenderFX {
public:
    // 40-byte controller record; the cursor character is its third smart
    // pointer (+24 within the record).
    struct Controller {
        float unknown0, unknown4, unknown8;
        int unknown12;
        gameswf::smart_ptr<gameswf::character> first;
        gameswf::smart_ptr<gameswf::character> second;
        gameswf::smart_ptr<gameswf::character> third;
        gameswf::smart_ptr<gameswf::character> fourth;
        gameswf::smart_ptr<gameswf::character> fifth;
        bool enabled;
    };
    struct DepthSearchData {
        void Init(gameswf::character* root, const char* name);
    };

    gameswf::character* Find(const char* name);
    gameswf::character* Find(const char* name, gameswf::character* parent);
    gameswf::character* DepthSearch(int depth);

    bool IsAnimOver(gameswf::character* character);
    bool IsAnimOver(const char* characterName);
    int GetFrameCount(gameswf::character* character);
    int GetFrameCount(const char* characterName);
    void GotoFrame(gameswf::character* character, int frame, bool play);
    void GotoFrame(const char* characterName, int frame, bool play);
    bool GotoFrame(gameswf::character* character, const char* label, bool play);
    bool GotoFrame(const char* characterName, const char* label, bool play);
    const char* GetText(gameswf::character* character);
    const char* GetText(const char* characterName);
    void SetVisible(const char* characterName, bool visible);
    void SetCursor(const char* characterName, int index);
    bool RegisterDisplayCallback(gameswf::character* character,
                                 void (*callback)(gameswf::render_state&, void*), void* context);
    bool RegisterDisplayCallback(const char* characterName,
                                 void (*callback)(gameswf::render_state&, void*), void* context);
    void SetText(gameswf::character* character, const char* text, bool option);
    void SetText(const char* characterName, const char* text, bool option);
    void SetColorFilter(gameswf::character* character, int filter, unsigned int color);
    void SetColorFilter(const char* characterName, int filter, unsigned int color);
    void SetColorTransform(gameswf::character* character, unsigned int multiply, unsigned int add);
    void SetColorTransform(const char* characterName, unsigned int multiply, unsigned int add);
    void SetPosition(gameswf::character* character, int x, int y);
    void SetPosition(const char* characterName, int x, int y);
    void SetEnabled(gameswf::character* character, bool enabled);
    void SetEnabled(const char* characterName, bool enabled);
    void SetFocus(gameswf::character* character, int index);
    void SetFocus(const char* characterName, int index);

private:
    unsigned char unknown0[24];
    DepthSearchData depthSearch;     // +24
    unsigned char unknown25[63];
    Controller controllers[1];       // +88, stride 40 (cursor at +112)
};

namespace {
// gameswf::character visibility flag at +171.
struct CharacterVisibility {
    unsigned char unknown0[171];
    bool visible;
};
inline void setCharacterVisible(gameswf::character* character, bool visible)
{
    reinterpret_cast<CharacterVisibility*>(character)->visible = visible;
}
}

gameswf::character* RenderFX::Find(const char* name, gameswf::character* parent)
{
    if (!parent || !name)
        return 0;
    depthSearch.Init(parent, name);
    return DepthSearch(0);
}

bool RenderFX::RegisterDisplayCallback(const char* characterName,
                                       void (*callback)(gameswf::render_state&, void*), void* context)
{
    return RegisterDisplayCallback(Find(characterName), callback, context);
}

bool RenderFX::IsAnimOver(const char* characterName)
{
    gameswf::character* character = Find(characterName);
    return character ? IsAnimOver(character) : 0;
}

int RenderFX::GetFrameCount(const char* characterName)
{
    gameswf::character* character = Find(characterName);
    return character ? GetFrameCount(character) : 0;
}

void RenderFX::GotoFrame(const char* characterName, int frame, bool play)
{
    gameswf::character* character = Find(characterName);
    if (character)
        GotoFrame(character, frame, play);
}

const char* RenderFX::GetText(const char* characterName)
{
    return GetText(Find(characterName));
}

void RenderFX::SetVisible(const char* characterName, bool visible)
{
    gameswf::character* character = Find(characterName);
    if (character)
        setCharacterVisible(character, visible);
}

void RenderFX::SetCursor(const char* characterName, int index)
{
    gameswf::character* character = Find(characterName);
    controllers[index].third.set_ref(character);
}

void RenderFX::SetText(const char* characterName, const char* text, bool option)
{
    SetText(Find(characterName), text, option);
}

void RenderFX::SetColorFilter(const char* characterName, int filter, unsigned int color)
{
    SetColorFilter(Find(characterName), filter, color);
}

void RenderFX::SetColorTransform(const char* characterName, unsigned int multiply, unsigned int add)
{
    SetColorTransform(Find(characterName), multiply, add);
}

void RenderFX::SetPosition(const char* characterName, int x, int y)
{
    SetPosition(Find(characterName), x, y);
}

void RenderFX::SetEnabled(const char* characterName, bool enabled)
{
    SetEnabled(Find(characterName), enabled);
}

bool RenderFX::GotoFrame(const char* characterName, const char* label, bool play)
{
    return GotoFrame(Find(characterName), label, play);
}

void RenderFX::SetFocus(const char* characterName, int index)
{
    SetFocus(Find(characterName), index);
}
