// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// MenuWidget.cpp, WidgetDialog.h and RenderFX.h. MIT notice in ../rendering/WCH-LICENSE.txt.

extern "C" void* memset(void* destination, int value, __SIZE_TYPE__ count);

namespace gameswf {
class character;
}

class MenuState;

// Isolated declarations for the native methods used by this constructor.
class RenderFX {
public:
    class Event;
    gameswf::character* Find(const char* name);
    void GotoFrame(gameswf::character* character, int frame, bool play);
};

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

}

static const char widgetStatisticsName[] = "widgetStatistics";
static const char widgetStatisticsAnimation[] = "widgetStatistics.anim";

Widgets::Statistics::Statistics()
    : MenuWidget(widgetStatisticsName), unknown20(0), unknown24(-1),
      unknown28(0), unknown32(0), animation(0), statisticCount(0)
{
    memset(statisticIds, -1, sizeof(statisticIds));
    animation = renderFX->Find(widgetStatisticsAnimation);
    renderFX->GotoFrame(animation, 0, false);
}
