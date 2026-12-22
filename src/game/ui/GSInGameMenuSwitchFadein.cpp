// GSInGameMenu::switchFadein. Reconstructed from Miami retail assembly:
// stores the flag in the static member s_switchFadeIn.

class GSInGameMenu {
public:
    static void switchFadein(bool fadeIn);

    static bool s_switchFadeIn;
};

void GSInGameMenu::switchFadein(bool fadeIn)
{
    s_switchFadeIn = fadeIn;
}
