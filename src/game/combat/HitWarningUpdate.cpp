// Adapted from pinned WCH HitWarning.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in ../rendering/WCH-LICENSE.txt.
// Partial observed storage: no complete HudElement inheritance/extent claim.
class HitWarning {
public:
    virtual ~HitWarning();
    virtual void update(double);
private:
    unsigned char unobserved4[84];
    int timers[4];
};

void HitWarning::update(double elapsed)
{
    const int amount = static_cast<int>(elapsed * 0.51f);
    if (timers[0] > 0) timers[0] -= amount;
    if (timers[1] > 0) timers[1] -= amount;
    if (timers[2] > 0) timers[2] -= amount;
    if (timers[3] > 0) timers[3] -= amount;
}
