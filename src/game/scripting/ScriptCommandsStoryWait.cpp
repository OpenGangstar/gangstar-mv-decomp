// Reconstructed from Miami retail assembly.
//
// Method: ScriptCommands::StoryWaitBeaten/StoryWaitKilled constructors (and
// StoryWaitBeaten's factory), the implicit ScriptCommand<Data::X> destructors,
// and StoryWaitKilled's header-inline destructor. ScriptCommand<Data::X> is
// instantiated implicitly here, so its weak vtable is emitted alongside
// (an extra definition, as in the other ScriptCommand factory units).
// Data::X's destructor is out of line in retail (its weak D2 is matched
// elsewhere), so it is declared without a body. ScriptCommands::X keeps
// setup() as key function, so its vtable stays external; its D2 is discarded.

class Script;
class IStreamBase;

void* CustomAlloc(unsigned int size, const char* file, int line, int category);

inline void* operator new(unsigned int size, const char* file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

#define SCRIPT_COMMANDS_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Scripts\\ScriptCommands.cpp"

class IScriptCommand {
public:
    explicit IScriptCommand(Script* owner) : script(owner) {}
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
    explicit ScriptCommand(Script* owner) : IScriptCommand(owner) {}
    virtual int getType() const;
    virtual void readData(IStreamBase* stream);
};

namespace Data {
struct StoryWaitBeaten {
    StoryWaitBeaten() : data12(0), data20(0), data28(0), data36(0), data44(0) {}
    virtual void read(IStreamBase* stream);
    virtual ~StoryWaitBeaten();
    virtual void finalize();

    int type;                 // +4
    int count8;
    int* data12;              // +12
    int count16;
    int* data20;              // +20
    int count24;
    int* data28;              // +28
    int count32;
    int* data36;              // +36
    int count40;
    int* data44;              // +44
};

struct StoryWaitKilled {
    StoryWaitKilled() : data12(0), data20(0), data28(0), data36(0), data44(0) {}
    virtual void read(IStreamBase* stream);
    virtual ~StoryWaitKilled();
    virtual void finalize();

    int type;                 // +4
    int count8;
    int* data12;              // +12
    int count16;
    int* data20;              // +20
    int count24;
    int* data28;              // +28
    int count32;
    int* data36;              // +36
    int count40;
    int* data44;              // +44
};
}

namespace ScriptCommands {
class StoryWaitBeaten : public ScriptCommand<Data::StoryWaitBeaten> {
public:
    explicit StoryWaitBeaten(Script* owner);
    virtual void setup();

    static IScriptCommand* create(Script* owner);
};

StoryWaitBeaten::StoryWaitBeaten(Script* owner) : ScriptCommand<Data::StoryWaitBeaten>(owner)
{
}

IScriptCommand* StoryWaitBeaten::create(Script* owner)
{
    return new (SCRIPT_COMMANDS_FILE, 4419, 1) StoryWaitBeaten(owner);
}

class StoryWaitKilled : public ScriptCommand<Data::StoryWaitKilled> {
public:
    explicit StoryWaitKilled(Script* owner);
    virtual void setup();
    virtual __attribute__((used)) ~StoryWaitKilled() {}
};

StoryWaitKilled::StoryWaitKilled(Script* owner) : ScriptCommand<Data::StoryWaitKilled>(owner)
{
}
}
