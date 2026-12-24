// GSCarRepairMenu.cpp: one source for the retail translation unit GSCarRepairMenu.cpp
// (STT_FILE #1594), verified in got-tools-v3.7 per-TU mode (miami_tu_v1). It merges the
// former units GSCarRepairMenuDraw2d.cpp and GSCarRepairMenuCtor.cpp, the
// GSCarRepairMenu parts of GameMenuStateStructors.cpp and GSMenuStubs.cpp, and the
// exact GSCarRepairMenu::dtor by Claude pool worker legacy-b (GSMenuStateDtors.cpp), on
// one class view. Functions appear in retail address order.
//
// Adapted from WCH GSCarRepairMenu.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// Copyright (c) 2026 the Gangstar: West Coast Hustle decompilation contributors.
// WCH MIT notice retained at src/game/rendering/WCH-LICENSE.txt. Miami uses message
// 0x3023 and reaches the touch screen, HUD and player through their static instances.
//
// StateBase's virtual order is read from retail _ZTV9StateBase; only its destructor is
// inline, so its WEAK vtable stays with its retail owner. GSCarRepairMenu's key function
// is ctor, so _ZTV15GSCarRepairMenu is emitted here (an uncredited extra).
//
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 color and rectangle interfaces.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

// Shared header statics of gameloft::ai: the vehicle state transition tables.
namespace gameloft {
namespace ai {

struct TransitionTable {
    TransitionTable(const int* transitions, int count) : transitions(transitions), count(count) {}

    const int* transitions;
    int count;
};

static const int civ_vehicle_trans[] = {
    0, 2, 3, 1, 0, 1, 1, 2, 3,
};

static const int cop_vehicle_trans[] = {
    1, 0, 1, 1, 2, 5, 1, 3, 5, 5, 4, 6, 5, 6, 3, 3, 7,
    5, 3, 4, 2, 6, 3, 5, 6, 0, 2, 2, 3, 5, 2, 1, 1,
};

static const int scripted_vehicle_trans[] = {
    1, 0, 1, 1, 2, 1, 5, 0, 5, 5, 6, 3, 3, 7, 5, 3, 5, 7,
};

static const TransitionTable civ_vehicle(civ_vehicle_trans, 9);
static const TransitionTable cop_vehicle(cop_vehicle_trans, 33);
static const TransitionTable scripted_vehicle(scripted_vehicle_trans, 18);

}
}

namespace glitch {
namespace core {

template<class T> class position2d {
public:
    position2d(T x, T y) : X(x), Y(y) {}

    T X, Y;
};

template<class T> class rect {
public:
    rect(T left, T top, T right, T bottom)
        : UpperLeftCorner(left, top), LowerRightCorner(right, bottom) {}

    position2d<T> UpperLeftCorner;
    position2d<T> LowerRightCorner;
};

}  // namespace core

namespace video {

class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};

class C2DDriver {
public:
    void draw2DRectangle(SColor color, const core::rect<int>& rectangle,
                         const core::rect<int>* clip);
};

}  // namespace video

class IDevice;

}  // namespace glitch

typedef char VerifyRepairDrawValues[
    sizeof(glitch::video::SColor) == 4 && sizeof(glitch::core::rect<int>) == 16 ? 1 : -1];

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

class StateMachine {
public:
    static StateMachine* getInstance();
    double getTimeStamp() const;
    void popState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
};

class AchievementManager {
public:
    static AchievementManager* s_achievementManager;
    void recordRepair(int cost);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void pause();
    void resume();
};

class MenuState;

class MenuManager {
public:
    static MenuManager* getInstance();
    int getDepth() const;
    void hideTexts();
    void showTexts();
    MenuState* getState(const char* name) const;
    void push(const char* name, bool keep);
    int getRepairCost() const;
};

namespace Menus {
class Confirm {
public:
    bool Confirmed() const;
};

class Dialog {
public:
    void SetMessage(int id);
};

class ConfirmPayment : public Dialog {
public:
    void SetPrice(int price);
};
}

class TouchScreenBase {
public:
    static TouchScreenBase* s_touchScreenBase;
    void clear();
};

class CHudManager {
public:
    static CHudManager* s_hudManager;
    void show();
    void hide();
};

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Character {
public:
    void reparentNodeAndInheritOrientation(glitch::scene::ISceneNode* parent, glitch::scene::ISceneNode* node);
    void reparentToWorld();

    unsigned char unknown0[16];
    glitch::scene::ISceneNode* node;  // +16
};

class Vehicle {
public:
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
    virtual void unknown25();
    virtual void unknown26();
    virtual void unknown27();
    virtual void unknown28();
    virtual void unknown29();
    virtual void unknown30();
    virtual void unknown31();
    virtual void unknown32();
    virtual void unknown33();
    virtual void unknown34();
    virtual void unknown35();
    virtual void unknown36();
    virtual void unknown37();
    virtual void unknown38();
    virtual void unknown39();
    virtual void unknown40();
    virtual void Stop();
    virtual void unknown42();
    virtual void unknown43();
    virtual void unknown44();
    virtual void unknown45();
    virtual void unknown46();
    virtual void unknown47();
    virtual void unknown48();
    virtual void unknown49();
    virtual void unknown50();
    virtual void unknown51();
    virtual void refreshDamage();     // slot 52 (+208)

    void repair(bool full);

    unsigned char unknownFields[336 - 4];
    glitch::scene::ISceneNode* seatNode;    // +336
    unsigned char unknown154[344 - 340];
    glitch::scene::ISceneNode* driverNode;  // +344
    unsigned char unknown15c[640 - 348];
    Character* driver;                      // +640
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
    virtual Vehicle* getVehicle();

    void subCash(int amount);
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
    virtual void dtor(const StateMachine*);
    virtual void pause(const StateMachine*);
    virtual void resume(const StateMachine*);
    virtual void update(StateMachine*);
    virtual void draw(const StateMachine*);
    virtual void draw2d(const StateMachine*);
    virtual void sleep(const StateMachine*);
    virtual void wakeup(const StateMachine*);
    virtual bool IsKindOf(int);
    virtual bool isDrawable();
};

class GSCarRepairMenu : public StateBase {
public:
    GSCarRepairMenu();
    virtual ~GSCarRepairMenu();
    virtual void ctor(const StateMachine* machine);
    virtual void dtor(const StateMachine* machine);
    virtual void update(StateMachine* machine);
    virtual void draw(const StateMachine* machine);
    virtual void draw2d(const StateMachine* machine);

private:
    int state;           // +4
    int fadeDuration;    // +8
    int timer;           // +12
    int menuDepth;       // +16
    Vehicle* vehicle;    // +20
};

GSCarRepairMenu::GSCarRepairMenu()
    : state(0), fadeDuration(0), timer(0), menuDepth(0), vehicle(0)
{
}

GSCarRepairMenu::~GSCarRepairMenu() {}

void GSCarRepairMenu::draw(const StateMachine*) {}

void GSCarRepairMenu::draw2d(const StateMachine*)
{
    if (state == 0)
        return;

    int alpha;
    switch (state) {
    case 2:
        alpha = 255;
        goto draw;
    case 3:
        alpha = (255 * timer) / fadeDuration;
        break;
    case 1:
        alpha = (-255 * timer) / fadeDuration + 255;
        break;
    default:
        return;
    }
    if (alpha <= 0)
        return;

draw:
    Application* application = Application::GetInstance();
    glitch::IDevice* device = *reinterpret_cast<glitch::IDevice* const*>(
        reinterpret_cast<const unsigned char*>(application) + 0x179bc);
    glitch::video::C2DDriver* driver = *reinterpret_cast<glitch::video::C2DDriver* const*>(
        reinterpret_cast<const unsigned char*>(device) + 20);
    int width, height;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor(alpha, 0, 0, 0),
                           glitch::core::rect<int>(0, 0, width, height), 0);
}

// Runs the repair: waits for the confirmation, takes the payment, repairs the vehicle
// behind a black screen with the driver detached, then fades back and leaves the state.
void GSCarRepairMenu::update(StateMachine* machine)
{
    vehicle->refreshDamage();
    if (menuDepth < MenuManager::getInstance()->getDepth())
        return;
    timer = static_cast<int>(timer - machine->getTimeStamp());
    switch (state) {
    case 1:
        if (timer < 0) {
            state = 2;
            timer = 2000;
            fadeDuration = 2000;
            SoundManager::getInstance()->fireAndForget(98, 0, false, 0);
            Character* driver = vehicle->driver;
            if (driver) {
                driver->reparentNodeAndInheritOrientation(vehicle->seatNode, driver->node);
                driver->reparentToWorld();
                vehicle->repair(false);
                driver->reparentNodeAndInheritOrientation(vehicle->driverNode, driver->node);
            } else {
                vehicle->repair(false);
            }
        }
        break;
    case 2:
        if (timer < 0) {
            state = 3;
            timer = 500;
            fadeDuration = 500;
        }
        break;
    // Retail's merged tails need this case between 2 and 3.
    default: {
        bool confirmed
            = reinterpret_cast<Menus::Confirm*>(MenuManager::getInstance()->getState("CarRepair"))->Confirmed();
        if (!confirmed || !vehicle) {
            SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
            StateMachine::getInstance()->popState();
            break;
        }
        SoundManager::getInstance()->fireAndForget(96, 0, false, 0);
        Player* player = Player::s_player;
        player->subCash(MenuManager::getInstance()->getRepairCost());
        AchievementManager* achievements = AchievementManager::s_achievementManager;
        achievements->recordRepair(MenuManager::getInstance()->getRepairCost());
        state = 1;
        timer = 500;
        fadeDuration = 500;
        break;
    }
    case 3:
        if (timer < 0)
            StateMachine::getInstance()->popState();
        break;
    }
}

void GSCarRepairMenu::dtor(const StateMachine*)
{
    MenuManager::getInstance()->showTexts();
    CHudManager::s_hudManager->show();
    ScriptManager::getInstance()->resume();
}

void GSCarRepairMenu::ctor(const StateMachine*)
{
    TouchScreenBase::s_touchScreenBase->clear();
    ScriptManager::getInstance()->pause();
    CHudManager::s_hudManager->hide();
    menuDepth = MenuManager::getInstance()->getDepth();
    MenuManager::getInstance()->hideTexts();
    Menus::ConfirmPayment* dialog = reinterpret_cast<Menus::ConfirmPayment*>(MenuManager::getInstance()->getState("CarRepair"));
    dialog->SetMessage(0x3023);
    dialog->SetPrice(MenuManager::getInstance()->getRepairCost());
    MenuManager::getInstance()->push("CarRepair", false);
    vehicle = Player::s_player->getVehicle();
    if (vehicle)
        vehicle->Stop();
}
