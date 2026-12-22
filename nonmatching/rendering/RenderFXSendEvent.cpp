// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami RenderFX::SendEvent notifies the listener (+252) and, unless the
// event was consumed (+36), forwards it to ActionScript. Miami adds the
// drag-over/drag-out cases (10 and 11).

namespace gameswf {
class character;
class as_value;
}

static const char sendEventFocusIn[] = "on_focus_in";
static const char sendEventFocusOut[] = "on_focus_out";
static const char sendEventClicked[] = "on_clicked";
static const char sendEventPress[] = "onPress";
static const char sendEventRelease[] = "onRelease";
static const char sendEventReleaseOutside[] = "onReleaseOutside";
static const char sendEventRollOver[] = "onRollOver";
static const char sendEventRollOut[] = "onRollOut";
static const char sendEventDragOver[] = "onDragOver";
static const char sendEventDragOut[] = "onDragOut";

class RenderFX {
public:
    struct Event {
        gameswf::character* character;     // +0
        unsigned char unknown4[4];
        unsigned int type;                 // +8
        unsigned char unknown12[24];
        bool consumed;                     // +36
    };

    class EventListener {
    public:
        virtual void OnEvent(Event& event);
    };

    void InvokeASCallback(gameswf::character* character, const char* name,
                          const gameswf::as_value* arguments = 0, int argumentCount = 0);
    void SendEvent(Event& event);

private:
    unsigned char unknown0[252];
    EventListener* listener;               // +252
};

void RenderFX::SendEvent(Event& event)
{
    listener->OnEvent(event);
    if (event.consumed)
        return;
    switch (event.type) {
    case 0:
        InvokeASCallback(event.character, sendEventFocusIn);
        break;
    case 1:
        InvokeASCallback(event.character, sendEventFocusOut);
        break;
    case 2:
        InvokeASCallback(event.character, sendEventClicked);
        break;
    case 4:
        InvokeASCallback(event.character, sendEventPress);
        break;
    case 6:
        InvokeASCallback(event.character, sendEventRelease);
        break;
    case 7:
        InvokeASCallback(event.character, sendEventReleaseOutside);
        break;
    case 8:
        InvokeASCallback(event.character, sendEventRollOver);
        break;
    case 9:
        InvokeASCallback(event.character, sendEventRollOut);
        break;
    case 10:
        InvokeASCallback(event.character, sendEventDragOver);
        break;
    case 11:
        InvokeASCallback(event.character, sendEventDragOut);
        break;
    }
}
