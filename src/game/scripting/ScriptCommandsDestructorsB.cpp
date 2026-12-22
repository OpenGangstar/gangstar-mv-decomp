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
struct ActorAcquireTarget {
    virtual void read(IStreamBase* stream);
    virtual __attribute__((used)) ~ActorAcquireTarget()
    {
        delete[] data12;
    }
    virtual void finalize();

    int type;                 // +4
    int unknown8;
    int* data12;            // +12
};
}

extern template class ScriptCommand<Data::ActorAcquireTarget>;

namespace ScriptCommands {
class ActorAcquireTarget : public ScriptCommand<Data::ActorAcquireTarget> {
public:
    virtual void setup();
    virtual __attribute__((used)) ~ActorAcquireTarget() {}
};
}

namespace Data {
struct ActorCanFight {
    virtual void read(IStreamBase* stream);
    virtual __attribute__((used)) ~ActorCanFight()
    {
        delete[] data16;
    }
    virtual void finalize();

    int type;                 // +4
    int unknown8;
    int unknown12;
    int* data16;            // +16
};
}

extern template class ScriptCommand<Data::ActorCanFight>;

namespace ScriptCommands {
class ActorCanFight : public ScriptCommand<Data::ActorCanFight> {
public:
    virtual void setup();
    virtual __attribute__((used)) ~ActorCanFight() {}
};
}

namespace Data {
struct ActorMove {
    virtual void read(IStreamBase* stream);
    virtual __attribute__((used)) ~ActorMove()
    {
        delete[] data20;
    }
    virtual void finalize();

    int type;                 // +4
    int unknown8;
    int unknown12;
    int unknown16;
    int* data20;            // +20
};
}

extern template class ScriptCommand<Data::ActorMove>;

namespace ScriptCommands {
class ActorMove : public ScriptCommand<Data::ActorMove> {
public:
    virtual void setup();
    virtual __attribute__((used)) ~ActorMove() {}
};
}

namespace Data {
struct ActorSetAnim {
    virtual void read(IStreamBase* stream);
    virtual __attribute__((used)) ~ActorSetAnim()
    {
        delete[] data24;
    }
    virtual void finalize();

    int type;                 // +4
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
    int* data24;            // +24
};
}

extern template class ScriptCommand<Data::ActorSetAnim>;

namespace ScriptCommands {
class ActorSetAnim : public ScriptCommand<Data::ActorSetAnim> {
public:
    virtual void setup();
    virtual __attribute__((used)) ~ActorSetAnim() {}
};
}
