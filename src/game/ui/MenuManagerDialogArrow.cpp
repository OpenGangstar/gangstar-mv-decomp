// MenuManager helpers that toggle menu clips by their RenderFX names.
// Reconstructed from Miami retail assembly; clip names are the retail strings.

namespace gameswf {
class as_value;
}

class RenderFX {
public:
    void SetVisible(const char* characterName, bool visible);
    void InvokeASCallback(const char* target, const char* method, const gameswf::as_value* args, int argCount);
};

class MenuManager {
public:
    void hideChapterIntro();
    void showTexts();
    void hideTexts();
    void hideDialogArrow();
    void showDialogArrow();
    void popTo(const char* name, bool animate, bool notify);
    void hideTutorial();
    void push(const char* name, bool animate);
    void showTutorial();

private:
    unsigned char unobserved0[180];
    RenderFX* renderFX;  // +180
    unsigned char unobserved184[292];
    bool tutorialActive;  // +476
    unsigned char unobserved477[39];
    int chapterIntroState;  // +516
};

void MenuManager::hideDialogArrow()
{
    renderFX->SetVisible("dialogArrow", false);
}

void MenuManager::showDialogArrow()
{
    renderFX->SetVisible("dialogArrow", true);
}
