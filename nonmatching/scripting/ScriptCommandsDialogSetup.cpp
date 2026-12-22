// Reconstructed from Miami retail assembly.
// ScriptCommands::Dialog::setup.

extern int currentScriptSound;
extern bool currentScriptSoundCompleted;

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

class LevelObject {
public:
    virtual void characterSlot0();
    virtual void characterSlot1();
    virtual void characterSlot2();
    virtual void characterSlot3();
    virtual void characterSlot4();
    virtual void characterSlot5();
    virtual void characterSlot6();
    virtual void characterSlot7();
    virtual void characterSlot8();
    virtual void characterSlot9();
    virtual void characterSlot10();
    virtual void characterSlot11();
    virtual void characterSlot12();
    virtual void characterSlot13();
    virtual void characterSlot14();
    virtual void characterSlot15();
    virtual void characterSlot16();
    virtual void characterSlot17();
    virtual void characterSlot18();
    virtual void characterSlot19();
    virtual void characterSlot20();
    virtual void characterSlot21();
    virtual void characterSlot22();
    virtual void characterSlot23();
    virtual void characterSlot24();
    virtual void characterSlot25();
    virtual void characterSlot26();
    virtual void characterSlot27();
    virtual void characterSlot28();
    virtual void characterSlot29();
    virtual void characterSlot30();
    virtual void characterSlot31();
    virtual void characterSlot32();
    virtual void characterSlot33();
    virtual void characterSlot34();
    virtual void characterSlot35();
    virtual void characterSlot36();
    virtual void characterSlot37();
    virtual void characterSlot38();
    virtual void characterSlot39();
    virtual void characterSlot40();
    virtual void characterSlot41();
    virtual void characterSlot42();
    virtual void characterSlot43();
    virtual void characterSlot44();
    virtual void characterSlot45();
    virtual void characterSlot46();
    virtual void characterSlot47();
    virtual void characterSlot48();
    virtual void characterSlot49();
    virtual void characterSlot50();
    virtual void characterSlot51();
    virtual void characterSlot52();
    virtual void characterSlot53();
    virtual void characterSlot54();
    virtual void characterSlot55();
    virtual void characterSlot56();
    virtual void characterSlot57();
    virtual void characterSlot58();
    virtual void characterSlot59();
    virtual void characterSlot60();
    virtual void characterSlot61();
    virtual void characterSlot62();
    virtual void characterSlot63();
    virtual void characterSlot64();
    virtual void characterSlot65();
    virtual void characterSlot66();
    virtual void characterSlot67();
    virtual void characterSlot68();
    virtual void characterSlot69();
    virtual void characterSlot70();
    virtual void characterSlot71();
    virtual void characterSlot72();
    virtual void characterSlot73();
    virtual void characterSlot74();
    virtual void characterSlot75();
    virtual void characterSlot76();
    virtual void characterSlot77();
    virtual void characterSlot78();
    virtual void characterSlot79();
    virtual void characterSlot80();
    virtual void characterSlot81();
    virtual void characterSlot82();
    virtual void characterSlot83();
    virtual void characterSlot84();
    virtual void characterSlot85();
    virtual void characterSlot86();
    virtual void characterSlot87();
    virtual void characterSlot88();
    virtual void characterSlot89();
    virtual void characterSlot90();
    virtual void characterSlot91();
    virtual void characterSlot92();
    virtual void characterSlot93();
    virtual void characterSlot94();
    virtual void characterSlot95();
    virtual void characterSlot96();
    virtual void characterSlot97();
    virtual void playAnimation(int animation, float speed, int start, int priority,
                               int blend, int loops);   // +392

    unsigned char unknown004[0x584 - 4];
    unsigned int animationFlags;            // +0x584
};

class Character : public LevelObject {
public:
    int getNameStrID() const;
    bool isInAVehicle() const;
};

class IScriptCommand;

class ECinematics_hud {
public:
    enum EAnim {
        AnimDown = 0,
        AnimUp = 1,
        AnimDownHigh = 6,
        AnimUpHigh = 7,
        EA_FORCE_32BIT = 0x7fffffff
    };
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void setCurrentDialog(IScriptCommand* command);
    void setAnimBarsDown(ECinematics_hud::EAnim anim);
    void setAnimBarsUp(ECinematics_hud::EAnim anim);
    int getDialogSound(int text) const;
    void removeRandomAnimation(Character* character);
    void addRandomAnimation(Character* character, int animation, int delay);
};

class MenuManager {
public:
    enum eText {
        TextDialog = 2,
        TextDialogName = 20,
        TextDialogNameHigh = 21,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
    void showDialogArrow();

    unsigned char unknown000[484];
    int dialogLimit;                        // +484
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop,
               float volume, int priority, bool relative, float pitch, void (*callback)());
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class Dialog : public Command {
public:
    void setup();
    void end();
    void computeTextTime(int text);
    static void endSoundCallback();

private:
    unsigned char unknown10[12];
    const char* speakerName;                // +28
    int animation;                          // +32
    int animationDelay;                     // +36
    int text;                               // +40
    int duration;                           // +44
    int sound;                              // +48
    int textTime;                           // +52
    int unknown38;
    int soundHandle;                        // +60
    int soundTime;                          // +64
    bool noSound;                           // +68
    bool listening;                         // +69
};

void Dialog::setup()
{
    int lines;
    end();
    ScriptManager* manager = ScriptManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    Character* speaker = 0;
    int nameID = -1;
    if (speakerName[0]) {
        speaker = static_cast<Character*>(script->findObject(speakerName));
        nameID = speaker->getNameStrID();
    }
    script->target = speaker;
    manager->setCurrentDialog(reinterpret_cast<IScriptCommand*>(this));
    lines = -1;
    menu->setText(MenuManager::TextDialog, text, &lines);
    manager->setAnimBarsDown(ECinematics_hud::AnimDown);
    manager->setAnimBarsUp(ECinematics_hud::AnimUp);
    MenuManager::eText nameText = MenuManager::TextDialogName;
    if (320 - lines < menu->dialogLimit) {
        manager->setAnimBarsDown(ECinematics_hud::AnimDownHigh);
        manager->setAnimBarsUp(ECinematics_hud::AnimUpHigh);
        nameText = MenuManager::TextDialogNameHigh;
    }
    menu->setText(nameText, nameID, 0);
    menu->showDialogArrow();
    textTime = duration;
    computeTextTime(text);
    soundTime = 0;
    sound = ScriptManager::getInstance()->getDialogSound(text);
    noSound = sound < 0;
    currentScriptSound = sound;
    currentScriptSoundCompleted = false;
    if (speaker) {
        ScriptManager::getInstance()->removeRandomAnimation(speaker);
        if (animation != -1 && !(speaker->animationFlags & 1) && !speaker->isInAVehicle()) {
            if (animationDelay)
                ScriptManager::getInstance()->addRandomAnimation(speaker, animation, -animationDelay);
            else
                speaker->playAnimation(animation, 1.0f, 0, 7, 300, animationDelay);
        }
    }
    if (sound >= 0)
        soundHandle = SoundManager::getInstance()->playEx(sound, 0, false, 1.0f, 0, false, 1.0f,
                                                          endSoundCallback);
    listening = false;
}

}
