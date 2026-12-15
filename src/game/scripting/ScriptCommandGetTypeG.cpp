// Reconstructed from Miami retail assembly.
// ScriptCommand<T>::getType accessors; the command type is stored at +12.
// Partial ABI view: only the explicitly instantiated getType bodies are
// emitted.
namespace Data {
struct ActorGetOut;
struct ActorGetIn;
struct ActorDrive;
struct ActorExitClimb;
struct ActorStartClimb;
struct ActorUpdateHurdle;
struct ActorStartHurdle;
struct ActorGoTo;
struct ActorDie;
struct ActorAttack;
}

template <class T>
class ScriptCommand {
public:
    int getType() const;

private:
    unsigned char unknown0[12];
    int type; // +12
};

template <class T>
int ScriptCommand<T>::getType() const
{
    return type;
}

template int ScriptCommand<Data::ActorGetOut>::getType() const;
template int ScriptCommand<Data::ActorGetIn>::getType() const;
template int ScriptCommand<Data::ActorDrive>::getType() const;
template int ScriptCommand<Data::ActorExitClimb>::getType() const;
template int ScriptCommand<Data::ActorStartClimb>::getType() const;
template int ScriptCommand<Data::ActorUpdateHurdle>::getType() const;
template int ScriptCommand<Data::ActorStartHurdle>::getType() const;
template int ScriptCommand<Data::ActorGoTo>::getType() const;
template int ScriptCommand<Data::ActorDie>::getType() const;
template int ScriptCommand<Data::ActorAttack>::getType() const;
