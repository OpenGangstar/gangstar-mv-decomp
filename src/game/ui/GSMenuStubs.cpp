// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/GS*Menu.cpp. See src/game/world/WCH-LICENSE.txt.
// Empty game-state draw/update hooks of the Miami menu states.

class StateMachine;

class GSBustedMenu {
public:
    void draw(const StateMachine* machine);
    void draw2d(const StateMachine* machine);
};

class GSCarRentalMenu {
public:
    void update(StateMachine* machine);
    void draw(const StateMachine* machine);
};

class GSCarRepairMenu {
public:
    void draw(const StateMachine* machine);
};

class GSInGameMenu {
public:
    void draw(const StateMachine* machine);
};

class GSMainMenu {
public:
    void draw(const StateMachine* machine);
    void draw2d(const StateMachine* machine);
};

class GSSideMissionMenu {
public:
    void draw(const StateMachine* machine);
    void draw2d(const StateMachine* machine);
};

class GSWeaponShopMenu {
public:
    void update(StateMachine* machine);
    void draw(const StateMachine* machine);
};

void GSBustedMenu::draw(const StateMachine*) {}
void GSBustedMenu::draw2d(const StateMachine*) {}
void GSCarRentalMenu::update(StateMachine*) {}
void GSCarRentalMenu::draw(const StateMachine*) {}
void GSCarRepairMenu::draw(const StateMachine*) {}
void GSInGameMenu::draw(const StateMachine*) {}
void GSMainMenu::draw(const StateMachine*) {}
void GSMainMenu::draw2d(const StateMachine*) {}
void GSSideMissionMenu::draw(const StateMachine*) {}
void GSSideMissionMenu::draw2d(const StateMachine*) {}
void GSWeaponShopMenu::update(StateMachine*) {}
void GSWeaponShopMenu::draw(const StateMachine*) {}
