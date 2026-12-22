// Reconstructed from Miami retail assembly.
//
// ScriptCommands::X and Data::X destructors are header-inline: retail keeps
// D1 and D0 (and the this-adjusting thunks for the Data::X base at +8) as
// weak COMDAT copies and has no D2. `used` makes this translation unit emit
// them; the D2 bodies are discarded. ScriptCommands::X keeps setup() and
// Data::X keeps read() as key functions, so their vtables stay external;
// ScriptCommand<Data::X> is an explicit-instantiation declaration, so its
// vtable is not instantiated here.

class Script;
class IStreamBase;

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual bool update(int elapsed);
    virtual void exit();
    virtual void revert();
    virtual void suspend();
    virtual void resume();

protected:
    Script* script;           // +4
};

template <class T>
class ScriptCommand : public IScriptCommand, public T {
public:
    virtual int getType() const;
    virtual void readData(IStreamBase* stream);
};

namespace Data {
struct ActorDrive {
    virtual void read(IStreamBase* stream);
    virtual __attribute__((used)) ~ActorDrive()
    {
        delete[] data12;
    }
    virtual void finalize();

    int type;                 // +4
    int unknown8;
    int* data12;              // +12
};
}

extern template class ScriptCommand<Data::ActorDrive>;

namespace ScriptCommands {
class ActorDrive : public ScriptCommand<Data::ActorDrive> {
public:
    virtual void setup();
    virtual __attribute__((used)) ~ActorDrive() {}
};
}
