// Reconstructed from Miami retail assembly.
// Script commands that resolve their object into the script's current target
// (+20), or act on that target.

class LevelObject {
};

class Character : public LevelObject {
public:
    void knockOut();
    void allowCatchup();
    void steerTowardDeepWater();
};

class Script {
public:
    LevelObject* findObject(const char* name) const;

    void resolveTarget(const char* name)
    {
        target = findObject(name);
    }

private:
    unsigned char unknown0[20];

public:
    LevelObject* target; // +20
};

namespace ScriptCommands {

class TargetCommand {
protected:
    void* vtable;
    Script* script;          // +4
    unsigned char unknown8[12];
    const char* objectName;  // +20

    Character* targetActor() const
    {
        return static_cast<Character*>(script->target);
    }
};

class ActorWaitStop : public TargetCommand {
public:
    void setup();
};

void ActorWaitStop::setup()
{
    script->resolveTarget(objectName);
}

class ActorWaitGetIn : public TargetCommand {
public:
    void setup();
};

void ActorWaitGetIn::setup()
{
    script->resolveTarget(objectName);
}

class ActorWaitGetOut : public TargetCommand {
public:
    void setup();
};

void ActorWaitGetOut::setup()
{
    script->resolveTarget(objectName);
}

class StoryWaitStolen : public TargetCommand {
public:
    void setup();
};

void StoryWaitStolen::setup()
{
    script->resolveTarget(objectName);
}

class ActorArrestTarget : public TargetCommand {
public:
    void setup();
};

void ActorArrestTarget::setup()
{
    script->resolveTarget(objectName);
}

class VehicleDestroy : public TargetCommand {
public:
    void setup();
};

void VehicleDestroy::setup()
{
    LevelObject* object = script->findObject(objectName);
    script->target = object;
}

class ActorKnockOut : public TargetCommand {
public:
    void setup();
};

void ActorKnockOut::setup()
{
    targetActor()->knockOut();
}

class ActorAllowCatchup : public TargetCommand {
public:
    void setup();
};

void ActorAllowCatchup::setup()
{
    targetActor()->allowCatchup();
}

class ActorSteerTowardDeepWater : public TargetCommand {
public:
    void setup();
};

void ActorSteerTowardDeepWater::setup()
{
    targetActor()->steerTowardDeepWater();
}

}
