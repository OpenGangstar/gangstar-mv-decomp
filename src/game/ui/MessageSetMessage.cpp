// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/Message.cpp:182 and 207. See src/game/rendering/WCH-LICENSE.txt.
//
// Miami clears the message text slot first and keeps a replacement message
// pending only when it differs from the one already shown.

extern "C" char* strcpy(char* destination, const char* source);

class MenuManager {
public:
    enum eText { TextNone = 0, TextLast = 0x7fffffff };

    static MenuManager* getInstance();
    bool setText(eText slot, int textId, int* arguments);
};

// Partial storage view confirmed by the Message routines.
class Message {
public:
    void setMessage(int textId, int duration, MenuManager::eText slot);
    void setMessage(const char* text, int duration);
    void setTimer(int duration);
    void setAnim(int animation);
    void clearMessage(bool immediate);

private:
    unsigned char unknown0[92];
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

void Message::setMessage(int id, int duration, MenuManager::eText slot)
{
    MenuManager::getInstance()->setText(textSlot, -1, 0);
    if (!timedDisplay || id == -1 || textId == id) {
        textId = id;
        setTimer(duration);
        textSlot = slot;
        if (textId != -1)
            setAnim(messageAnimation);
        else
            setAnim(-1);
    } else {
        textId = id;
        setTimer(duration);
        textSlot = slot;
        clearMessage(false);
        pendingMessage = true;
    }
}

void Message::setMessage(const char* text, int duration)
{
    strcpy(messageText, text);
    textId = -2;
    setTimer(duration);
    if (timedDisplay) {
        clearMessage(false);
        pendingMessage = true;
    } else if (textId != -1) {
        setAnim(messageAnimation);
    }
}
