// Adapted from MIT-licensed WCH HUD show methods at
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
// Independent ABI views only; no allocation or whole-library ODR claim.
class CHudManager;
class HudElement {
public:
    virtual ~HudElement();
    virtual void update(double);
    virtual void hide();
    virtual void show();
};
class IHud {
public:
    virtual void show() = 0;
    virtual void hide() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;
protected:
    bool visible;
    unsigned long long visibilityBits;
    CHudManager* manager;
};
class CCameraHud : public IHud {
public:
    // Inherited slots retain show/hide order; the real hide definition owns
    // metadata in this isolated declaration view, not this selected method.
    virtual void hide();
    virtual void show();
};
class CSniperHud : public IHud {
public:
    virtual void hide();
    virtual void show();
};
static inline HudElement* component(CHudManager* manager, unsigned int offset)
{
    return *reinterpret_cast<HudElement**>(reinterpret_cast<unsigned char*>(manager) + offset);
}

void CCameraHud::show()
{
    visible = true;
    if (visibilityBits & (1ULL << 0)) component(manager, 40)->show();
    if (visibilityBits & (1ULL << 5)) component(manager, 72)->show();
    if (visibilityBits & (1ULL << 26)) component(manager, 76)->show();
    if (visibilityBits & (1ULL << 6)) component(manager, 80)->show();
    if (visibilityBits & (1ULL << 7)) component(manager, 156)->show();
    if (visibilityBits & (1ULL << 10)) component(manager, 160)->show();
    if (visibilityBits & (1ULL << 29)) component(manager, 164)->show();
    if (visibilityBits & (1ULL << 27)) component(manager, 168)->show();
    if (visibilityBits & (1ULL << 13)) component(manager, 180)->show();
    if (visibilityBits & (1ULL << 12)) component(manager, 188)->show();
    if (visibilityBits & (1ULL << 8)) component(manager, 208)->show();
    if (visibilityBits & (1ULL << 25)) component(manager, 176)->show();
    if (visibilityBits & (1ULL << 28)) component(manager, 192)->show();
    if (visibilityBits & (1ULL << 31)) {
        component(manager, 132)->show();
        component(manager, 136)->show();
        component(manager, 140)->show();
    }
    if (visibilityBits & (1ULL << 32)) component(manager, 124)->show();
}

void CSniperHud::show()
{
    visible = true;
    if (visibilityBits & (1ULL << 0)) component(manager, 40)->show();
    if (visibilityBits & (1ULL << 5)) component(manager, 72)->show();
    if (visibilityBits & (1ULL << 26)) component(manager, 76)->show();
    if (visibilityBits & (1ULL << 6)) component(manager, 80)->show();
    if (visibilityBits & (1ULL << 7)) component(manager, 156)->show();
    if (visibilityBits & (1ULL << 10)) component(manager, 160)->show();
    if (visibilityBits & (1ULL << 29)) component(manager, 164)->show();
    if (visibilityBits & (1ULL << 27)) component(manager, 168)->show();
    if (visibilityBits & (1ULL << 13)) component(manager, 180)->show();
    if (visibilityBits & (1ULL << 12)) component(manager, 188)->show();
    if (visibilityBits & (1ULL << 8)) component(manager, 208)->show();
    if (visibilityBits & (1ULL << 25)) component(manager, 176)->show();
    if (visibilityBits & (1ULL << 28)) component(manager, 192)->show();
    if (visibilityBits & (1ULL << 30)) {
        component(manager, 128)->show();
        component(manager, 136)->show();
        component(manager, 140)->show();
    }
    if (visibilityBits & (1ULL << 32)) component(manager, 124)->show();
}
