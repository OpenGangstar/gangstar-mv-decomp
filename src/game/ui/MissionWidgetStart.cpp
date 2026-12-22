// Widgets::Mission::Start, written from the Miami retail Thumb code. It
// remembers the mission script, then walks its leading commands: a
// StoryWaitCheckpoint (type 142) whose checkpoint exists teleports the player
// there and skips the menu fade-in and mission fade-out; other checkpoint
// (142) and type 167 commands are skipped.

class LevelObject;

class ScriptCommand {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual int getType() const;
};

namespace ScriptCommands {
class StoryWaitCheckpoint : public ScriptCommand {
public:
    const char* getCheckpointName() const;
};
}

class Script {
public:
    ScriptCommand* peekCommand(int index) const;
};

class ScriptManager {
public:
    static LevelObject* findObject(const char* name);
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void missionSkipFadeOut();
};

class GSInGameMenu {
public:
    static void skipFadeIn();
};

class Player {
public:
    static Player* s_player;

    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual void unknown23();
    virtual void unknown24();
    virtual void teleportTo(LevelObject* object);
};

class MenuWidget {
public:
    virtual ~MenuWidget();

protected:
    void* character;
    void* renderFX;
    void* listener;
    bool visible;
    bool enabled;
};

namespace Widgets {
class Mission : public MenuWidget {
public:
    void Start();

private:
    Script* script;
    Script* startedScript;
};
}

void Widgets::Mission::Start()
{
    startedScript = script;
    int index = 0;
    ScriptCommand* command;
    do {
        command = script->peekCommand(index++);
        if (command->getType() == 142) {
            LevelObject* object = ScriptManager::findObject(
                static_cast<ScriptCommands::StoryWaitCheckpoint*>(command)->getCheckpointName());
            if (object) {
                Player::s_player->teleportTo(object);
                GSInGameMenu::skipFadeIn();
                StoryManager::getInstance()->missionSkipFadeOut();
                return;
            }
        }
    } while (command->getType() == 142 || command->getType() == 167);
}
