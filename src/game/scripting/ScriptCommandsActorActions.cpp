// Reconstructed from Miami retail assembly.
// Actor script commands whose setup resolves the named actor in the owning
// script and issues one Character action.

class LevelObject {
};

class Character : public LevelObject {
public:
    void bumpManeuver();
    void copStop();
    void correctCrash();
    void cutoffManeuver();
    void drawWeapon();
    void meleeAttack();
    void meleeFlinch();
    void meleeHit();
    void meleeKick();
    void pitManeuver();
    void reloadWeapon();
    void startBurst();
    void stopForObject();
    void stopShooting();
    void useWeapon(bool fire);
    void detachProp();
};

class Script {
public:
    LevelObject* findObject(const char* name) const;
};

namespace ScriptCommands {

// Common layout of the commands below: the owning script at +4 and the
// actor name at +20.
class ActorCommand {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[12];
    const char* actorName;   // +20

    Character* findActor() const
    {
        return static_cast<Character*>(script->findObject(actorName));
    }
};

class ActorReload : public ActorCommand {
public:
    void setup();
};

void ActorReload::setup()
{
    findActor()->reloadWeapon();
}

class ActorCopStop : public ActorCommand {
public:
    void setup();
};

void ActorCopStop::setup()
{
    findActor()->copStop();
}

class ActorMeleeHit : public ActorCommand {
public:
    void setup();
};

void ActorMeleeHit::setup()
{
    findActor()->meleeHit();
}

class ActorMeleeKick : public ActorCommand {
public:
    void setup();
};

void ActorMeleeKick::setup()
{
    findActor()->meleeKick();
}

class ActorStartBurst : public ActorCommand {
public:
    void setup();
};

void ActorStartBurst::setup()
{
    findActor()->startBurst();
}

class ActorMeleeAttack : public ActorCommand {
public:
    void setup();
};

void ActorMeleeAttack::setup()
{
    findActor()->meleeAttack();
}

class ActorMeleeFlinch : public ActorCommand {
public:
    void setup();
};

void ActorMeleeFlinch::setup()
{
    findActor()->meleeFlinch();
}

class ActorPitManeuver : public ActorCommand {
public:
    void setup();
};

void ActorPitManeuver::setup()
{
    findActor()->pitManeuver();
}

class ActorRaiseWeapon : public ActorCommand {
public:
    void setup();
};

void ActorRaiseWeapon::setup()
{
    findActor()->drawWeapon();
}

class ActorBumpManeuver : public ActorCommand {
public:
    void setup();
};

void ActorBumpManeuver::setup()
{
    findActor()->bumpManeuver();
}

class ActorCorrectCrash : public ActorCommand {
public:
    void setup();
};

void ActorCorrectCrash::setup()
{
    findActor()->correctCrash();
}

class ActorStopShooting : public ActorCommand {
public:
    void setup();
};

void ActorStopShooting::setup()
{
    findActor()->stopShooting();
}

class ActorStopForObject : public ActorCommand {
public:
    void setup();
};

void ActorStopForObject::setup()
{
    findActor()->stopForObject();
}

class ActorCutoffManeuver : public ActorCommand {
public:
    void setup();
};

void ActorCutoffManeuver::setup()
{
    findActor()->cutoffManeuver();
}

class ActorShoot : public ActorCommand {
public:
    void setup();
};

void ActorShoot::setup()
{
    findActor()->useWeapon(true);
}

class PropAttach {
public:
    void revert();

private:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[16];
    const char* actorName;   // +24
};

void PropAttach::revert()
{
    static_cast<Character*>(script->findObject(actorName))->detachProp();
}

}
