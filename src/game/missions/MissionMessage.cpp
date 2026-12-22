// Mission::message.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Message's virtual
// slots before showMessage are placeholders and none of its virtuals is
// defined here, so no vtable is emitted.

namespace glitch { namespace core { template<class T> class vector3d; } }

class SoundManager {
public:
    static SoundManager* getInstance();
    int fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop,
        int volume);
};

class Message {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void slot15(); virtual void slot16();
    virtual void showMessage(int text, int duration, int priority); // +68
};

class CHudManager {
public:
    unsigned char unknown0[0xcc];
    Message* objectiveMessage;      // +204
    static CHudManager* s_hudManager;
};

class Mission {
public:
    void message(int text);
    void setTextToPrint(int text);

private:
    unsigned char unknown0[0x8];
    int textTimer;                  // +8
    int textDuration;               // +12
    unsigned char unknown16[0x14 - 0x10];
    int text;                       // +20
};

void Mission::message(int newText)
{
    if (text != newText) {
        setTextToPrint(newText);
        if (newText != -1)
            SoundManager::getInstance()->fireAndForget(101, 0, false, 0);
    }
    int duration = newText != -1 ? 3000 : 0;
    textTimer = duration;
    textDuration = duration;
    CHudManager::s_hudManager->objectiveMessage->showMessage(text, duration, 10);
}
