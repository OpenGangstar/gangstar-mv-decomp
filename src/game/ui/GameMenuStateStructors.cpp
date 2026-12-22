// Constructors and destructors of the Miami menu game states.
// Pattern as in src/game/app/GameStateStructors.cpp (adapted from
// gangstar-wch-decomp 69988911, src/game/core/StateBase.h; see
// src/game/world/WCH-LICENSE.txt). Each destructor body is empty, so only the
// inline StateBase destructor's vtable store survives. The vtables are
// defined with each state's key function (ctor) elsewhere.

class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
};

class GSBlockingTutorial : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSBlockingTutorial();
    virtual ~GSBlockingTutorial();

private:
    int unknown4;
};

GSBlockingTutorial::GSBlockingTutorial() : unknown4(0) {}

GSBlockingTutorial::~GSBlockingTutorial() {}

class GSBustedMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSBustedMenu();
    virtual ~GSBustedMenu();

private:
    int unknown4;
    int unknown8;
};

GSBustedMenu::GSBustedMenu() : unknown8(0) {}

GSBustedMenu::~GSBustedMenu() {}

class GSCarRentalMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSCarRentalMenu();
    virtual ~GSCarRentalMenu();
};

GSCarRentalMenu::GSCarRentalMenu() {}

GSCarRentalMenu::~GSCarRentalMenu() {}

class GSCarRepairMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSCarRepairMenu();
    virtual ~GSCarRepairMenu();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
};

GSCarRepairMenu::GSCarRepairMenu() : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0) {}

GSCarRepairMenu::~GSCarRepairMenu() {}

class GSInGameMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSInGameMenu();
    virtual ~GSInGameMenu();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
};

GSInGameMenu::GSInGameMenu() : unknown4(0), unknown8(0), unknown12(0), unknown16(0) {}

GSInGameMenu::~GSInGameMenu() {}

class GSMainMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSMainMenu();
    virtual ~GSMainMenu();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
};

GSMainMenu::GSMainMenu() : unknown4(0), unknown8(0), unknown12(0), unknown16(0) {}

GSMainMenu::~GSMainMenu() {}

class GSSideMissionMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSSideMissionMenu();
    virtual ~GSSideMissionMenu();

private:
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
};

GSSideMissionMenu::GSSideMissionMenu() : unknown4(0), unknown8(0), unknown12(0), unknown16(0), unknown20(0) {}

GSSideMissionMenu::~GSSideMissionMenu() {}

class GSUpsell : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSUpsell();
    virtual ~GSUpsell();
};

GSUpsell::GSUpsell() {}

GSUpsell::~GSUpsell() {}

class GSWeaponShopMenu : public StateBase {
public:
    virtual void ctor(const StateMachine* machine);
    GSWeaponShopMenu();
    virtual ~GSWeaponShopMenu();
};

GSWeaponShopMenu::GSWeaponShopMenu() {}

GSWeaponShopMenu::~GSWeaponShopMenu() {}
