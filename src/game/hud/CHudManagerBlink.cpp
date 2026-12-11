// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/hud/CHudManager.cpp:363-394. MIT notice in src/game/rendering/WCH-LICENSE.txt.

class HudElement {
public:
    void blink(bool enabled, bool force);
};

class CHudManager {
    // Partial Miami layout inferred from blink, load, and the button queries.
    unsigned char beforeAnalogStick[0x28];
    HudElement* analogStick;
    HudElement* wheel;
    unsigned char betweenWheelAndButtons[8];
    HudElement* buttonAt38;
    HudElement* buttonAt3c;
    HudElement* buttonAt40;
    HudElement* buttonAt44;
    HudElement* enterVehicleButton;
    HudElement* enterShopButton;
    HudElement* buttonAt50;
    HudElement* slideControlAt54;
    HudElement* slideControlAt58;
    unsigned char betweenSlideControlsAndCoverButton[0x10];
    HudElement* coverButton;
    HudElement* buttonAt70;
    unsigned char beforeAnimatedButton[8];
    HudElement* animatedButtonAt7c;
    unsigned char beforeWeaponSelector[0x50];
    HudElement* weaponSelector;

public:
    void blink(int component);
};

void CHudManager::blink(int component)
{
    switch (component) {
    case 0:
        analogStick->blink(true, false);
        break;
    case 1:
        slideControlAt58->blink(true, false);
        wheel->blink(true, false);
        break;
    case 2:
        slideControlAt54->blink(true, false);
        buttonAt38->blink(true, false);
        buttonAt40->blink(true, false);
        buttonAt3c->blink(true, false);
        buttonAt44->blink(true, false);
        break;
    case 3:
        buttonAt50->blink(true, false);
        break;
    case 4:
        enterVehicleButton->blink(true, true);
        break;
    case 5:
        enterShopButton->blink(true, true);
        break;
    case 6:
        weaponSelector->blink(true, false);
        break;
    case 7:
        coverButton->blink(true, false);
        break;
    case 8:
        buttonAt70->blink(true, false);
        break;
    case 9:
        animatedButtonAt7c->blink(true, true);
        break;
    }
}
