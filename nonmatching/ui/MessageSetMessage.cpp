// Adapted from Gangstar: West Coast Hustle, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// MIT license: see the retained WCH license accompanying this reconstruction.

class MenuManager {
public:
    // The observed call sites pass these slot words. The full enum is unresolved.
    enum eText {
        ObservedText9 = 9,
        ObservedText11 = 11,
        ObservedText12 = 12,
        TextForceWidth = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText slot, int textId, int* arguments);
};

class Message {
    unsigned char prefix[92];
    int messageAnimation;
    int defaultAnimation;
    MenuManager::eText textSlot;
    int timer;
    int animationId;
    int currentTextId;
    char messageText[32];
    bool timedDisplay;
    bool untimed;
    bool pendingMessage;

public:
    void setMessage(int textId, int duration, MenuManager::eText slot);

private:
    void setTimer(int duration);
    void clearMessage(bool clearAnimation);
    void setAnim(int animation);
};

void Message::setMessage(int textId, int duration, MenuManager::eText slot)
{
    MenuManager* menu = MenuManager::getInstance();
    menu->setText(textSlot, -1, 0);

    if (timedDisplay && textId != -1 && currentTextId != textId) {
        currentTextId = textId;
        setTimer(duration);
        textSlot = slot;
        clearMessage(false);
        pendingMessage = true;
    } else {
        currentTextId = textId;
        setTimer(duration);
        textSlot = slot;
        if (currentTextId != -1)
            setAnim(messageAnimation);
        else
            setAnim(-1);
    }
}
