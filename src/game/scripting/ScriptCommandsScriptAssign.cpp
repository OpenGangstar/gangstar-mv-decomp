// Reconstructed from Miami retail assembly.
// ScriptCommands::ScriptAssign::setup.

extern "C" int strcmp(const char*, const char*);

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    virtual void levelSlot0();
    virtual void levelSlot1();
    virtual void levelSlot2();
    virtual void levelSlot3();
    virtual void levelSlot4();
    virtual void setSource(LevelObject* object);
    virtual void levelSlot6();
    virtual void setDestination(LevelObject* object);
    virtual void levelSlot8();
    virtual void setTarget(LevelObject* object);
    virtual void levelSlot10();
    virtual void setVehicle(LevelObject* object);
    virtual void levelSlot12();
    virtual void levelSlot13();
    virtual void levelSlot14();
    virtual void levelSlot15();
    virtual void levelSlot16();
    virtual void levelSlot17();
    virtual void levelSlot18();
    virtual void levelSlot19();
    virtual void levelSlot20();
    virtual void levelSlot21();
    virtual void levelSlot22();
    virtual void levelSlot23();
    virtual void levelSlot24();
    virtual void levelSlot25();
    virtual void levelSlot26();
    virtual void levelSlot27();
    virtual void levelSlot28();
    virtual void levelSlot29();
    virtual void levelSlot30();
    virtual void levelSlot31();
    virtual void levelSlot32();
    virtual void levelSlot33();
    virtual void levelSlot34();
    virtual void levelSlot35();
    virtual void levelSlot36();
    virtual void levelSlot37();
    virtual void levelSlot38();
    virtual void levelSlot39();
    virtual void levelSlot40();
    virtual void levelSlot41();
    virtual void levelSlot42();
    virtual void levelSlot43();
    virtual void levelSlot44();
    virtual void levelSlot45();
    virtual void levelSlot46();
    virtual void levelSlot47();
    virtual void levelSlot48();
    virtual void levelSlot49();
    virtual void levelSlot50();
    virtual void levelSlot51();
    virtual void levelSlot52();
    virtual void levelSlot53();
    virtual void levelSlot54();
    virtual void levelSlot55();
    virtual void levelSlot56();
    virtual void levelSlot57();
    virtual void levelSlot58();
    virtual void levelSlot59();
    virtual void levelSlot60();
    virtual void levelSlot61();
    virtual void levelSlot62();
    virtual void levelSlot63();
    virtual void levelSlot64();
    virtual void levelSlot65();
    virtual void levelSlot66();
    virtual LevelObject* getVehicleObject();
};

class Character : public LevelObject {
public:
    vector3df getCoverDestination() const;
    void setDestination(const vector3df& destination, int mode);

    unsigned char unknown004[0x64c - 4];
    LevelObject* attackTarget;              // +0x64c
};

class GameObjectManager {
public:
    static bool isCharacter(const LevelObject* object);
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

static const char subjectRole[] = "Subject";
static const char sourceRole[] = "Source";
static const char destinationRole[] = "Destination";
static const char coverRole[] = "Cover";
static const char guardZoneRole[] = "GuardZone";
static const char targetRole[] = "Target";
static const char attackTargetRole[] = "AttackTarget";
static const char vehicleRole[] = "Vehicle";

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class ScriptAssign : public Command {
public:
    void setup();

private:
    unsigned char unknown10[4];
    const char* objectName;                 // +20
    unsigned char unknown18[4];
    const char* role;                       // +28
};

void ScriptAssign::setup()
{
    LevelObject* object = script->findObject(objectName);
    if (strcmp(role, subjectRole) == 0) {
        script->target = object;
        return;
    }
    LevelObject* subject = script->target;
    if (!subject)
        return;
    if (strcmp(role, sourceRole) == 0) {
        subject->setSource(object);
    } else if (strcmp(role, destinationRole) == 0) {
        if (strcmp(objectName, coverRole) == 0) {
            if (GameObjectManager::isCharacter(subject)) {
                Character* character = static_cast<Character*>(subject);
                character->setDestination(character->getCoverDestination(), 31);
            }
        } else {
            subject->setDestination(object);
        }
    } else if (strcmp(role, guardZoneRole) == 0) {
        subject->setDestination(object);
    } else if (strcmp(role, coverRole) == 0) {
        if (GameObjectManager::isCharacter(subject)) {
            Character* character = static_cast<Character*>(subject);
            character->setDestination(character->getCoverDestination(), 31);
        }
    } else if (strcmp(role, targetRole) == 0) {
        subject->setTarget(object);
    } else if (strcmp(role, attackTargetRole) == 0) {
        if (GameObjectManager::isCharacter(subject))
            static_cast<Character*>(subject)->attackTarget = object;
    } else if (strcmp(role, vehicleRole) == 0) {
        if (GameObjectManager::isCharacter(object))
            subject->setVehicle(object->getVehicleObject());
        else
            subject->setVehicle(object);
    }
}

}
