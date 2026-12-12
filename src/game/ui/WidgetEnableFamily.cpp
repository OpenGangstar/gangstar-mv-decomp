// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp, WidgetDialog.h and RenderFX.h.
// MIT notice retained in src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {
class character;
}

class MenuState;

class RenderFX {
public:
    class Event;
    gameswf::character* Find(const char* name);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

// Isolated declaration of the MenuWidget prefix and primary virtual order.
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

namespace Widgets {

class Statistics : public MenuWidget {
public:
    Statistics();
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    gameswf::character* animation;
    unsigned char unknown40[56];
    int statisticCount;
    int statisticIds[64];
};

// These two declarations cover only storage referenced by the selected methods.
class Achievements : public MenuWidget {
public:
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

    void Reset();

private:
    int unknown20;
    int unknown24;
    int unknown28;
    int unknown32;
    int unknown36;
    gameswf::character* animation;
};

class About : public MenuWidget {
public:
    virtual void Show();
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

private:
    int page;
    int unknown24;
    int unknown28;
    int unknown32;
    int unknown36;
    int unknown40;
    gameswf::character* animation;
};

void Statistics::Enable()
{
    MenuWidget::Enable();
    unknown20 = statisticCount;
    renderFX->GotoFrame(animation, 0, true);
}

void Achievements::Enable()
{
    MenuWidget::Enable();
    Reset();
}

void About::Enable()
{
    MenuWidget::Enable();
    page = 0;
    renderFX->GotoFrame(animation, 0, true);
}

}
