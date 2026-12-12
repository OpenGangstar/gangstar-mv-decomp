// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp and src/game/rendering/CharacterVisibility.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.
// Private isolated storage projection. Only observed fields and slots are used.

namespace gameswf { class character; }
class MenuState;
class RenderFX { public: class Event; };

class MenuWidget {
public:
    explicit MenuWidget(const char* name);
    ~MenuWidget();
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
// Miami MenuState::Notify is slot 15. Earlier virtual signatures are unknown.
struct MenuStateMethods {
    void (*unobserved[15])();
    void (*notify)(MenuState*, const MenuWidget*, int);
};

class MenuState {
public:
    void Notify(const MenuWidget* sender, int event)
    {
        methods->notify(this, sender, event);
    }

private:
    const MenuStateMethods* methods;
};

// Miami gameswf::character exposes get_play_state at vptr + 152.
struct CharacterMethods {
    void (*unobserved[38])();
    int (*getPlayState)(const gameswf::character*);
};

namespace gameswf {
class character {
public:
    int get_play_state() const { return methods->getPlayState(this); }

    void set_visible(bool value) { visible = value; }

private:
    const CharacterMethods* methods;
    unsigned char unobserved[167];
    bool visible;
};
}

namespace Widgets {
class Arrows : public MenuWidget {
public:
    void SetPageCount(int count, int page, bool reset);

private:
    int pageCount;
    int currentPage;
};

void Arrows::SetPageCount(int count, int page, bool reset)
{
    bool changed = pageCount != count;
    pageCount = count;
    if (changed || reset) {
        if (currentPage > 0)
            currentPage = currentPage < count - 1 ? currentPage : count - 1;
        else
            currentPage = page >= 0 && page < count && !reset ? page : 0;
    }
    if (listener && (reset || changed))
        listener->Notify(this, 2);
    character->set_visible(pageCount > 1);
}
}
