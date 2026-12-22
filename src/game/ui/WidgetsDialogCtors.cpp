// Widgets::Dialog, Confirm and ConfirmPayment constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Field offsets and initial values are from Miami retail assembly.

class RenderFX;
class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    MenuWidget(const char* name);
    virtual ~MenuWidget();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

class Dialog : public MenuWidget {
public:
    explicit Dialog(const char* name);
    virtual ~Dialog();

protected:
    int message;        // +20
    int pressedButton;  // +24
};

Dialog::Dialog(const char* name) : MenuWidget(name)
{
}

class Confirm : public Dialog {
public:
    explicit Confirm(const char* name);
    virtual ~Confirm();
};

Confirm::Confirm(const char* name) : Dialog(name)
{
}

static const char widgetConfirmName[] = "widgetConfirm";

class ConfirmPayment : public Confirm {
public:
    ConfirmPayment();
    virtual ~ConfirmPayment();

private:
    int price;  // +28
};

ConfirmPayment::ConfirmPayment() : Confirm(widgetConfirmName), price(0)
{
}

}  // namespace Widgets
