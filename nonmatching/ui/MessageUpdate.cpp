// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:41. See src/game/rendering/WCH-LICENSE.txt.
//
// Nonmatching research source; see the .md beside it.
// Miami advances the message animation through its first virtual slot and
// passes the elapsed time to AnimObject::IsAnimOver as a float.

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class MenuManager {
public:
    enum eText { TextNone = 0, TextLast = 0x7fffffff };

    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
    bool setText(eText slot, const char* text, int* arguments);
};

class AnimObject {
public:
    virtual void Update(int elapsed);  // slot 0
    bool IsAnimOver(float elapsed);
};

// Partial storage view confirmed by the Message routines.
class Message {
public:
    void update(double elapsed);
    void setAnim(int animation);
    void clearMessage(bool immediate);

private:
    unsigned char unknown0[88];
    AnimObject* animationObject;   // 88
    int messageAnimation;          // 92
    int defaultAnimation;          // 96
    MenuManager::eText textSlot;   // 100
    int timer;                     // 104
    int animationId;               // 108
    int textId;                    // 112
    char messageText[32];          // 116
    bool timedDisplay;             // 148
    bool untimed;                  // 149
    bool pendingMessage;           // 150
};

void Message::update(double elapsed)
{
    if (ScriptManager::getInstance()->isInCinematic())
        clearMessage(true);

    if (timedDisplay) {
        if (untimed)
            return;
        timer = static_cast<int>(timer - elapsed);
        if (timer > 0)
            return;
        setAnim(defaultAnimation);
        timedDisplay = false;
        return;
    }
    if (animationId == -1) {
        MenuManager::getInstance()->setText(textSlot, -1, 0);
        return;
    }
    animationObject->Update(static_cast<int>(elapsed));
    if (animationId == messageAnimation) {
        if (!animationObject->IsAnimOver(static_cast<float>(elapsed)) && animationId != -2)
            return;
        if (textId == -2)
            MenuManager::getInstance()->setText(textSlot, messageText, 0);
        else if (textId != -1)
            MenuManager::getInstance()->setText(textSlot, textId, 0);
        timedDisplay = true;
        return;
    }
    if (defaultAnimation == 0)
        return;
    if (textId == -2) {
        MenuManager::getInstance()->setText(textSlot, static_cast<const char*>(0), 0);
        textId = -1;
    } else if (textId != -1) {
        MenuManager::getInstance()->setText(textSlot, -1, 0);
    }
    if (animationObject->IsAnimOver(static_cast<float>(elapsed)) || animationId == -3)
        setAnim(-1);
    if (pendingMessage) {
        pendingMessage = false;
        if (textId != -1)
            setAnim(messageAnimation);
        else
            setAnim(-1);
    }
}
