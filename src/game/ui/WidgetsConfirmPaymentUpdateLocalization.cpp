// Widgets::ConfirmPayment::UpdateLocalization. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp:1898
// (see src/game/rendering/WCH-LICENSE.txt). Built with -fstack-protector.
// Miami's price colour is #0000FF. The empty message is a plain literal; the
// linker merged it into the tail of another string.

extern "C" int sprintf(char* buffer, const char* format, ...);

class StringManager {
public:
    const char* getString(int id) const;
    const char* formatAmount(int amount, bool currency, bool separators) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;  // +0x179e0
};

class RenderFX {
public:
    void SetText(const char* path, const char* text, bool html);
};

class MenuState;

namespace gameswf {
struct character;
}

class MenuWidget {
public:
    virtual ~MenuWidget();
    virtual void UpdateLocalization();

protected:
    gameswf::character* character;  // +4
    RenderFX* renderFX;             // +8
    MenuState* listener;            // +12
    bool visible;                   // +16
    bool enabled;                   // +17
};

namespace Widgets {

static const char confirmPaymentFormat[] = "%s <font color=\"#0000FF\">%s</font>";
static const char confirmPaymentMessagePath[] = "widgetConfirm.txtMessage";

class Confirm : public MenuWidget {
public:
    virtual ~Confirm();
    virtual void UpdateLocalization();
    int GetMessageId() const { return messageId; }

private:
    int messageId;  // +20
    int unknown24;  // +24
};

class ConfirmPayment : public Confirm {
public:
    virtual ~ConfirmPayment();
    virtual void UpdateLocalization();

private:
    int price;  // +28
};

void ConfirmPayment::UpdateLocalization()
{
    Confirm::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    const int id = GetMessageId();
    const char* message = id == -1 ? "" : strings->getString(id);
    char text[1024];
    sprintf(text, confirmPaymentFormat, message, strings->formatAmount(price, true, true));
    renderFX->SetText(confirmPaymentMessagePath, text, true);
}

}  // namespace Widgets
