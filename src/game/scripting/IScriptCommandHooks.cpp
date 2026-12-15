// Reconstructed from Miami retail assembly.
// Default IScriptCommand hooks. Declared non-virtual here so this unit emits
// only the selected bodies; the retail methods are virtual.
class IScriptCommand {
public:
    void setup();
    void skip();
    bool update(int elapsed);
    void exit();
    void revert();
    void suspend();
    void resume();
};

void IScriptCommand::setup()
{
}

void IScriptCommand::skip()
{
}

bool IScriptCommand::update(int)
{
    return true;
}

void IScriptCommand::exit()
{
}

void IScriptCommand::revert()
{
}

void IScriptCommand::suspend()
{
}

void IScriptCommand::resume()
{
}
