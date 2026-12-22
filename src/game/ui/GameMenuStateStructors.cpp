// Constructors and destructors of the Miami menu game states.
// Pattern as in src/game/app/GameStateStructors.cpp (adapted from
// gangstar-wch-decomp 69988911, src/game/core/StateBase.h; see
// src/game/world/WCH-LICENSE.txt). Each destructor body is empty, so only the
// inline StateBase destructor's vtable store survives. The vtables are
// defined with each state's key function (ctor) elsewhere. GSWeaponShopMenu's
// structors moved to the GSWeaponShopMenu.cpp TU unit.
// defined with each state's key function (ctor) elsewhere. The GSBustedMenu structors
// moved to the GSBustedMenu.cpp TU unit.

class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual void ctor(const StateMachine*);
};

// GSUpsell's constructors and destructors are defined in GSUpsell.cpp (its retail TU).
