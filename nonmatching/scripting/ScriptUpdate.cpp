// Miami Script::update reconstruction (retail assembly).
// Runs the current command until it blocks, skipping skippable commands
// while blocking commands are skipped, and finalizes an ended script.

class EventManager {
public:
    static EventManager* s_eventManager;
    void refresh();
};

class ScriptCommand {
public:
    virtual void unknownSlot0();
    virtual void skip();                    // +4
    virtual bool update(int dt);            // +8
    virtual void end();                     // +12
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool areBlockingCommandsSkipped() const;
};

class Script {
public:
    void update(int dt);
    int getState() const;
    bool ended() const;
    void finalize();
    void nextCommand();

private:
    unsigned char unknown00[8];
    int currentCommand;                     // +8
    unsigned char unknown0c[4];
    ScriptCommand** commands;               // +16
    unsigned char unknown14[36 - 20];
    bool skippable;                         // +36
};

void Script::update(int dt)
{
    EventManager* eventManager = EventManager::s_eventManager;
    ScriptManager* manager = ScriptManager::getInstance();
    if (getState() != 2) {
        if (ended())
            finalize();
        return;
    }
    {
        if (!ended() && currentCommand == -1)
            nextCommand();

        for (bool advanced = true; getState() == 2 && !ended() && advanced; ) {
            if (manager->areBlockingCommandsSkipped()) {
                if (!skippable) {
                    advanced = false;
                    continue;
                }
                commands[currentCommand]->skip();
            } else {
                advanced = commands[currentCommand]->update(dt);
                if (!advanced)
                    continue;
            }
            commands[currentCommand]->end();
            nextCommand();
            eventManager->refresh();
        }
    }

    if (ended())
        finalize();
}
