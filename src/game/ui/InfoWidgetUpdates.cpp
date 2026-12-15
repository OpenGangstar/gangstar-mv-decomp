// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp:706 (updateInfoWidget) and :1459 (About::Update).
// See src/game/world/WCH-LICENSE.txt. Miami About pages over
// (textId - titleId) instead of WCH's fixed 280.

// Miami gameswf::character exposes get_play_state at vptr + 152.
namespace gameswf {
class character;
}

struct CharacterMethods {
    void (*unobserved[38])();
    int (*getPlayState)(const gameswf::character*);
};

namespace gameswf {
class character {
public:
    int get_play_state() const { return methods->getPlayState(this); }

private:
    const CharacterMethods* methods;
};
}  // namespace gameswf

class RenderFX {
public:
    class Event;
};

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();  // +24

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    unsigned char unobserved12[8];
};

namespace {
template <int extraPages>
inline void updateInfoWidget(MenuWidget* widget, gameswf::character* animation,
                             int& page, const int& pageCount, bool advanceFirst)
{
    if (animation->get_play_state() != 0)
        return;
    if (advanceFirst)
        page = pageCount ? (page + 1) % (pageCount + extraPages) : 0;
    widget->UpdateLocalization();
    page = pageCount ? (page + 1) % (pageCount + extraPages) : 0;
}
}  // namespace

namespace Widgets {

class Achievements : public MenuWidget {
public:
    void Update(bool advanceFirst);

private:
    int unknown20;                  // +20
    unsigned char unobserved24[16];
    gameswf::character* animation;  // +40
    unsigned char unobserved44[96];
    int unknown140;                 // +140
};

class Statistics : public MenuWidget {
public:
    void Update(bool advanceFirst);

private:
    int unknown20;                  // +20
    unsigned char unobserved24[12];
    gameswf::character* animation;  // +36
    unsigned char unobserved40[56];
    int unknown96;                  // +96
};

class About : public MenuWidget {
public:
    void Update(bool advanceFirst);

private:
    int page;                       // +20
    unsigned char unobserved24[12];
    int titleId;                    // +36
    int textId;                     // +40
    gameswf::character* animation;  // +44
};

}  // namespace Widgets

void Widgets::Achievements::Update(bool advanceFirst)
{
    updateInfoWidget<2>(this, animation, unknown20, unknown140, advanceFirst);
}

void Widgets::Statistics::Update(bool advanceFirst)
{
    updateInfoWidget<4>(this, animation, unknown20, unknown96, advanceFirst);
}

void Widgets::About::Update(bool advanceFirst)
{
    if (animation->get_play_state() == 0) {
        if (advanceFirst)
            page = (page + 1) % (textId - titleId);
        UpdateLocalization();
        page = (page + 1) % (textId - titleId);
    }
}
