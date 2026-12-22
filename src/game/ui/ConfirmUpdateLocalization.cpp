// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuWidget.cpp (Widgets::Confirm::UpdateLocalization). Its MIT
// notice is retained in WCH-LICENSE.txt. Miami uses text ids 0x102e/0x102f
// and reads the message id at widget+20.

extern "C" int sprintf(char*, const char*, ...);

class StringManager {
public:
    const char* getString(int id) const;
};

class Application {
public:
    static Application* GetInstance();
    StringManager* GetStringManager() const { return stringManager; }

private:
    unsigned char unknownPrefix[0x179e0];
    StringManager* stringManager;
};

namespace gameswf {
class character;
}

// Partial view of the character name at character+68 (small-string layout:
// size byte 0xff selects the heap buffer). Never constructed or copied.
struct CharacterNameView {
    unsigned char opaque[68];
    signed char localSize;
    char localBuffer[11];
    char* heapBuffer;
    const char* c_str() const { return localSize != -1 ? localBuffer : heapBuffer; }
};

class RenderFX {
public:
    struct Event;
    void SetText(const char* path, const char* text, bool html);
};

class MenuState;

class MenuWidget {
public:
    virtual bool AutoHide() const;
    virtual void Show();
    virtual void Hide(bool animate);
    virtual void Enable();
    virtual void Disable();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();

protected:
    const char* GetName() const { return reinterpret_cast<const CharacterNameView*>(character)->c_str(); }

    gameswf::character* character;
    RenderFX* renderFX;
    MenuState* listener;

private:
    bool visible;
    bool enabled;
};

namespace Widgets {

class Confirm : public MenuWidget {
public:
    virtual void Show();
    virtual void OnEvent(RenderFX::Event& event);
    virtual void UpdateLocalization();
    int GetMessageId() const { return messageId; }

private:
    int messageId;
};

}

static const char confirmMessageFormat[] = "%s.txtMessage";
static const char confirmYesFormat[] = "%s.btnYes.text";
static const char confirmNoFormat[] = "%s.btnNo.text";

void Widgets::Confirm::UpdateLocalization()
{
    StringManager* strings = Application::GetInstance()->GetStringManager();
    char name[128];
    if (GetMessageId() != -1) {
        sprintf(name, confirmMessageFormat, GetName());
        renderFX->SetText(name, strings->getString(GetMessageId()), true);
    }
    sprintf(name, confirmYesFormat, GetName());
    renderFX->SetText(name, strings->getString(0x102e), true);
    sprintf(name, confirmNoFormat, GetName());
    renderFX->SetText(name, strings->getString(0x102f), true);
}
