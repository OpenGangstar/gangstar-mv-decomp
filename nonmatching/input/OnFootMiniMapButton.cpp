// Reconstructed from Miami retail assembly. Opening the map from on foot
// first puts the weapon away (Character slot 41 when neither weapon flag at
// +1109/+1110 is set), stops all sounds and waits two seconds.

extern "C" unsigned int sleep(unsigned int seconds);

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int type;  // +8
};

class Character {
public:
    virtual ~Character();
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void holsterWeapon();  // slot 41 (+164)

    void lowerWeapon(bool instant);

    unsigned char unobserved4[1105];
    bool weaponLowered;    // +1109
    bool weaponHolstered;  // +1110
};

class GSInGameMenu {
public:
    static void switchFadein(bool fadein);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T>
    T* pushState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopAllSounds(int fadeTime);
};

class OnFootControlHandler {
public:
    void handleMiniMapButton(const EvVirtualButton* event);

    void* vtable;
    Character* character;  // +4
};

void OnFootControlHandler::handleMiniMapButton(const EvVirtualButton* event)
{
    if (event->type == 2) {
        if (character->weaponLowered || character->weaponHolstered) {
        } else {
            character->holsterWeapon();
        }
        character->lowerWeapon(true);
        SoundManager::getInstance()->stopAllSounds(0);
        sleep(2);
        GSInGameMenu::switchFadein(false);
        StateMachine::getInstance()->pushState<GSInGameMenu>();
    }
}
