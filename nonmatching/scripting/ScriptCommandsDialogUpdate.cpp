// Reconstructed from Miami retail assembly.
// ScriptCommands::Dialog::update.

extern bool currentScriptSoundCompleted;
extern int currentScriptSound;

namespace Data {
class AnimationSet {
};
}

class CharacterAnimator : public Data::AnimationSet {
public:
    bool isCurrentAnimation(int animation, bool sub) const;
    bool isAnimationEnded(bool sub) const;
};

class LevelObject {
};

class Character : public LevelObject {
public:
    unsigned char unknown00[44];
    CharacterAnimator animator;             // +44
};

class Application {
public:
    static Application* GetInstance();
};

class AnimationManager {
public:
    static AnimationManager* getInstance();
    static bool isSubAnimation(int animation);
    int getAnimation(const Data::AnimationSet& set, int index) const;
};

class ECinematics_hud {
public:
    enum EAnim {
        AnimDown = 0,
        AnimUp = 1,
        EA_FORCE_32BIT = 0x7fffffff
    };
};

class IScriptCommand;

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool canSkipDialog() const;
    void setCanSkipDialog(bool canSkip);
    void setAnimBarsDown(ECinematics_hud::EAnim anim);
    void setAnimBarsUp(ECinematics_hud::EAnim anim);

    unsigned char unknown00[24];
    bool screenPressed;                     // +24
};

class MenuManager {
public:
    enum eText {
        TextDialog = 2,
        TextDialogName = 20,
        TextDialogName2 = 21,
        ET_FORCE_32BIT = 0x7fffffff
    };

    static MenuManager* getInstance();
    void setText(eText text, int value, int* arguments);
    void hideDialogArrow();
};

class Script {
public:
    unsigned char unknown00[20];
    LevelObject* target;                    // +20
};

namespace ScriptCommands {

class Command {
protected:
    void* vtable;
    Script* script;                         // +4
    unsigned char unknown08[8];
};

class Dialog : public Command {
public:
    bool update(int dt);
    void end();
    void setListenAnimation();

private:
    unsigned char unknown10[16];
    int animation;                          // +32
    int animationDone;                      // +36
    unsigned char unknown28[12];
    int textTime;                           // +52
    int minimumTime;                        // +56
    int unknown3c;
    int soundTime;                          // +64
    bool unknown44;
    bool listening;                         // +69
};

bool Dialog::update(int dt)
{
    Character* speaker = static_cast<Character*>(script->target);
    Application::GetInstance();
    AnimationManager::getInstance();
    ScriptManager* manager = ScriptManager::getInstance();
    MenuManager* menu = MenuManager::getInstance();
    soundTime -= dt;
    textTime -= dt;
    minimumTime -= dt;
    if (manager->screenPressed && manager->canSkipDialog()) {
        end();
        manager->setCanSkipDialog(false);
    }
    int index = animation >= 0
        ? AnimationManager::getInstance()->getAnimation(speaker->animator, animation)
        : -1;
    if (speaker) {
        bool idle = animationDone == 0;
        if (index >= 0) {
            if (idle) {
                bool sub = !AnimationManager::isSubAnimation(index);
                bool current = speaker->animator.isCurrentAnimation(animation, sub);
                animationDone = speaker->animator.isAnimationEnded(sub) && current;
                if (!listening)
                    setListenAnimation();
            }
        } else if (idle && !listening) {
            setListenAnimation();
        }
    }
    if (((currentScriptSoundCompleted || currentScriptSound == -1) && minimumTime <= 0 &&
         textTime <= 0) || manager->screenPressed) {
        manager->setAnimBarsDown(ECinematics_hud::AnimDown);
        manager->setAnimBarsUp(ECinematics_hud::AnimUp);
        textTime = -1;
        menu->setText(MenuManager::TextDialog, -1, 0);
        menu->hideDialogArrow();
        MenuManager::getInstance()->setText(MenuManager::TextDialogName, -1, 0);
        MenuManager::getInstance()->setText(MenuManager::TextDialogName2, -1, 0);
        if (!listening)
            setListenAnimation();
        return true;
    }
    return false;
}

}
