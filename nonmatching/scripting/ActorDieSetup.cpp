// Reconstructed from Miami retail assembly.
// Near miss: ScriptCommands::ActorDie::setup (0x2f472c, 120 B).
// Build with the script-commands-object-forwarders flags. The full
// declarations live in src/game/scripting/ScriptCommandsObjectForwarders.cpp;
// this file carries only what ActorDie::setup needs.

class CharacterAnimator {
public:
    bool isCurrentMainAnimation(int animation) const;

    unsigned char unknown[4];
};

class LevelObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual ~LevelObject();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void die(bool silent, bool instant); // +244

    unsigned char unknown4[40];
};

class Character : public LevelObject {
public:
    CharacterAnimator animator;      // +44
    unsigned char unknown48[0x584 - 48];
    unsigned int stateFlags;         // +0x584
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown0[20];
    LevelObject* currentObject; // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[8];
};

class ActorDie : public Command {
public:
    void setup();

private:
    bool silent;             // +16
    bool instant;            // +17
    unsigned char unknown18[6];
    const char* actorName;   // +24
};

void ActorDie::setup()
{
    Character* actor = static_cast<Character*>(script->findObject(actorName));
    script->currentObject = actor;
    if (actor->stateFlags & 0x2000) {
        if (!actor->animator.isCurrentMainAnimation(74) && !actor->animator.isCurrentMainAnimation(89)
            && !actor->animator.isCurrentMainAnimation(72)) {
            actor->stateFlags = (actor->stateFlags & ~0x2000u) | 0x4000;
            return;
        }
    }
    if (!((actor->stateFlags >> 14) & 1) && !((actor->stateFlags >> 13) & 1))
        actor->die(silent, instant);
}

}
