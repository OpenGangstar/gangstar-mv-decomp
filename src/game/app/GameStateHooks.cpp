// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSFade.cpp and GSGameloftLogo.cpp. See src/game/world/WCH-LICENSE.txt.
// Empty state hooks.
class StateMachine;

class GSFade {
public:
    void draw(const StateMachine*);
};

void GSFade::draw(const StateMachine*)
{
}

class GSGameloftLogo {
public:
    void update(StateMachine*);
    void draw(const StateMachine*);
};

void GSGameloftLogo::update(StateMachine*)
{
}

void GSGameloftLogo::draw(const StateMachine*)
{
}
