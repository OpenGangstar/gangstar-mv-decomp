// DRAFT, NEVER COMPILED. MenuManager::setup, retail 0x356dd0, 2920 bytes.
// This is a reconstruction from the retail listing and makes no claim of a match.
// See MenuManagerSetupDraft.md. It is a fragment for MenuManagerBssBlock.cpp and does not
// compile alone.
//
// The statement order follows OpenGangstar/gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp (MIT notice in
// ../../src/game/rendering/WCH-LICENSE.txt).

// Class sizes are the retail allocation sizes; the padding is not understood.
namespace Widgets {
class MainMenu : public MenuWidget {
public:
    MainMenu();

private:
    unsigned char unknown20[36];
};

class IGMenu : public MenuWidget {
public:
    IGMenu();

private:
    unsigned char unknown20[56];
};

class Objective : public MenuWidget {
public:
    Objective();

private:
    unsigned char unknown20[8];
};

class Shop : public MenuWidget {
public:
    Shop();

private:
    unsigned char unknown20[56];
};

class MapLegend : public MenuWidget {
public:
    MapLegend();

private:
    unsigned char unknown20[36];
};

class Corruption : public MenuWidget {
public:
    Corruption();

private:
    unsigned char unknown20[4];
};

class Mission : public MenuWidget {
public:
    Mission();

private:
    unsigned char unknown20[12];
};

class Volumes : public MenuWidget {
public:
    Volumes();

    static int s_playlist;

private:
    unsigned char unknown20[4];
};

class Controls : public MenuWidget {
public:
    Controls();

private:
    unsigned char unknown20[8];
};

class Language : public MenuWidget {
public:
    Language();

private:
    unsigned char unknown20[4];
};

class Achievement : public MenuWidget {
public:
    Achievement();

private:
    unsigned char unknown20[4];
};

class Achievements : public MenuWidget {
public:
    Achievements();

private:
    unsigned char unknown20[124];
};

class Statistics : public MenuWidget {
public:
    Statistics();

private:
    unsigned char unknown20[336];
};

class Help : public MenuWidget {
public:
    Help();

private:
    unsigned char unknown20[4];
};

class About : public MenuWidget {
public:
    About();

private:
    unsigned char unknown20[132];
};

class Title : public MenuWidget {
public:
    Title();

private:
    unsigned char unknown20[4];
};

class Money : public MenuWidget {
public:
    Money();
};

class ContentBox : public MenuWidget {
public:
    ContentBox();
};

class Arrows : public MenuWidget {
public:
    Arrows();
    void ResetCurrentPage();
    void SetCurrentPage(bool next);

private:
    unsigned char unknown20[8];
};

class BackgroundInGame : public MenuWidget {
public:
    BackgroundInGame();
};

class BlackTopBar : public MenuWidget {
public:
    BlackTopBar();
};

class BackgroundMainMenu : public MenuWidget {
public:
    BackgroundMainMenu();
};

class Confirm : public MenuWidget {
public:
    Confirm(const char* name);

private:
    unsigned char unknown20[8];
};

class Tutorial : public MenuWidget {
public:
    Tutorial(const char* name);
    bool IsCursorPressed() const;

private:
    unsigned char unknown20[24];
};

class BlockingTutorial : public MenuWidget {
public:
    BlockingTutorial();

private:
    unsigned char unknown20[24];
};

class GameSetting : public MenuWidget {
public:
    GameSetting();

private:
    unsigned char unknown20[8];
};

class BlackBox : public MenuWidget {
public:
    BlackBox();

private:
    unsigned char unknown20[4];
};

class ConfirmPayment : public MenuWidget {
public:
    ConfirmPayment();

private:
    unsigned char unknown20[12];
};

class DemoBuy : public MenuWidget {
public:
    DemoBuy();
};

class BackgroundDemoBuy : public MenuWidget {
public:
    BackgroundDemoBuy();
};
} // namespace Widgets

namespace Menus {
class MainMenu : public MenuState {
public:
    MainMenu();

private:
    unsigned char unknown112[4];
};

class Map : public MenuState {
public:
    Map();

private:
    unsigned char unknown112[8];
};

class ServiceMissions : public MenuState {
public:
    ServiceMissions();

private:
    unsigned char unknown112[4];
};

class ServiceWeaponShop : public MenuState {
public:
    ServiceWeaponShop(const char* name);

private:
    unsigned char unknown112[12];
};

class ServiceCarRental : public MenuState {
public:
    ServiceCarRental(const char* name);

private:
    unsigned char unknown112[8];
};

class ServiceCorruption : public MenuState {
public:
    ServiceCorruption();
};

class OptionVolumes : public MenuState {
public:
    OptionVolumes();

private:
    unsigned char unknown112[4];
};

class OptionControls : public MenuState {
public:
    OptionControls();
};

class OptionLanguage : public MenuState {
public:
    OptionLanguage();
};

class OptionGameSettings : public MenuState {
public:
    OptionGameSettings();
    void Refresh();

private:
    unsigned char unknown112[52];
};

class InfoHelp : public MenuState {
public:
    InfoHelp();

private:
    unsigned char unknown112[4];
};

class InfoAbout : public MenuState {
public:
    InfoAbout();

private:
    unsigned char unknown112[4];
};

class InfoAchievements : public MenuState {
public:
    InfoAchievements();

private:
    unsigned char unknown112[4];
};

class InfoStatistics : public MenuState {
public:
    InfoStatistics();

private:
    unsigned char unknown112[4];
};

class Confirm : public MenuState {
public:
    Confirm(const char* name);

private:
    unsigned char unknown112[8];
};

class Achievement : public MenuState {
public:
    Achievement();

private:
    unsigned char unknown112[4];
};

class BlockingTutorial : public MenuState {
public:
    BlockingTutorial();
};

class Tutorial : public MenuState {
public:
    Tutorial(const char* name);
};

class InGameWeaponShop : public MenuState {
public:
    InGameWeaponShop();

private:
    unsigned char unknown112[12];
};

class InGameCarRental : public MenuState {
public:
    InGameCarRental();

private:
    unsigned char unknown112[8];
};

class CarRepair : public MenuState {
public:
    CarRepair();

private:
    unsigned char unknown112[8];
};

class CopBribe : public MenuState {
public:
    CopBribe();

private:
    unsigned char unknown112[8];
};

class Minisave : public MenuState {
public:
    Minisave();

private:
    unsigned char unknown112[8];
};

class Splash : public MenuState {
public:
    Splash();
};
} // namespace Menus

// Loads the rental table and the chapter texture names, starts RenderFX with the menu file
// and creates every widget and menu state.
void MenuManager::setup()
{
    ResStream rentalFile("./CarRentals.gmap", 1);
    DataStream rentals(rentalFile, DataStream::LittleEndian);
    s_CarRentalDataCount = rentals.ReadInt();
    if (s_CarRentalDataCount > 0) {
        s_CarRentalData = new (menuManagerSourcePath, 415, 2) Structs::CarRental*[s_CarRentalDataCount + 1];
        memset(s_CarRentalData, 0, (s_CarRentalDataCount + 1) * sizeof(Structs::CarRental*));
        for (int index = 0; index < s_CarRentalDataCount; ++index) {
            Structs::CarRental* rental = new (menuManagerSourcePath, 419, 1) Structs::CarRental();
            rental->Read(rentals);
            s_CarRentalData[index] = rental;
        }
    }

    ResStream textureFile("./ChapterTextures.array", 1);
    DataStream textures(textureFile, DataStream::LittleEndian);
    s_chapterTexturesCount = textures.ReadInt();
    s_chapterTexturesNames = new (menuManagerSourcePath, 428, 2) const char*[s_chapterTexturesCount];
    s_chapterTextures = new (menuManagerSourcePath, 429, 2) glitch::video::ITexture*[s_chapterTexturesCount];
    for (int index = 0; index < s_chapterTexturesCount; ++index) {
        s_chapterTexturesNames[index] = textures.ReadAndAllocateString();
        s_chapterTextures[index] = 0;
    }
    textures.Close();
    textureFile.Close();

    unknown44 = CHudManager::s_hudManager->miniMap->unknown44;
    for (int index = 0; index < 4; ++index) {
        cursors[index].y = -1.0f;
        cursors[index].x = -1.0f;
        cursors[index].pressed = 0;
    }

    RenderFX::InitializationParameters parameters;
    parameters.driver = Application::GetInstance()->GetDevice()->getVideoDriver();
    parameters.outlineWidth = 512;
    parameters.outlineHeight = 512;
    parameters.glyphOption = true;
    parameters.textureLoader = SwfTextureLoader;
    RenderFX::Initialize(parameters);

    menuFX = new (menuManagerSourcePath, 459, 1) MyMenuFX();
    menuFX->Load("./newmenu.fua", 0);
    menuFX->SetInputBehavior(0x84);

    widgets.resize(35);
    widgets[0] = new (menuManagerSourcePath, 467, 1) Widgets::MainMenu();
    widgets[1] = new (menuManagerSourcePath, 468, 1) Widgets::IGMenu();
    widgets[2] = new (menuManagerSourcePath, 469, 1) Widgets::Objective();
    widgets[3] = new (menuManagerSourcePath, 470, 1) Widgets::Shop();
    widgets[4] = new (menuManagerSourcePath, 471, 1) Widgets::MapLegend();
    widgets[5] = new (menuManagerSourcePath, 472, 1) Widgets::Corruption();
    widgets[6] = new (menuManagerSourcePath, 473, 1) Widgets::Mission();
    widgets[7] = new (menuManagerSourcePath, 474, 1) Widgets::Volumes();
    widgets[8] = new (menuManagerSourcePath, 475, 1) Widgets::Controls();
    widgets[9] = new (menuManagerSourcePath, 476, 1) Widgets::Language();
    widgets[10] = new (menuManagerSourcePath, 477, 1) Widgets::Achievement();
    widgets[11] = new (menuManagerSourcePath, 478, 1) Widgets::Achievements();
    widgets[12] = new (menuManagerSourcePath, 479, 1) Widgets::Statistics();
    widgets[13] = new (menuManagerSourcePath, 480, 1) Widgets::Help();
    widgets[14] = new (menuManagerSourcePath, 481, 1) Widgets::About();
    widgets[15] = new (menuManagerSourcePath, 482, 1) Widgets::Title();
    widgets[16] = new (menuManagerSourcePath, 483, 1) Widgets::Money();
    widgets[17] = new (menuManagerSourcePath, 484, 1) Widgets::ContentBox();
    widgets[18] = new (menuManagerSourcePath, 485, 1) Widgets::Arrows();
    widgets[19] = new (menuManagerSourcePath, 486, 1) Widgets::BackgroundInGame();
    widgets[32] = new (menuManagerSourcePath, 487, 1) Widgets::BlackTopBar();
    widgets[20] = new (menuManagerSourcePath, 488, 1) Widgets::BackgroundMainMenu();
    widgets[21] = new (menuManagerSourcePath, 489, 1) Widgets::Confirm("widgetConfirm");
    widgets[22] = new (menuManagerSourcePath, 490, 1) MenuWidget("widgetCarRepair");
    widgets[23] = new (menuManagerSourcePath, 491, 1) Widgets::Tutorial("widgetTutorial");
    widgets[24] = new (menuManagerSourcePath, 492, 1) Widgets::BlockingTutorial();
    widgets[26] = new (menuManagerSourcePath, 493, 1) MenuWidget("widgetSplashKorean");
    widgets[27] = new (menuManagerSourcePath, 494, 1) MenuWidget("widgetSplashJapanese");
    widgets[25] = new (menuManagerSourcePath, 495, 1) MenuWidget("widgetSplash");
    widgets[31] = new (menuManagerSourcePath, 496, 1) MenuWidget("widgetRetroEffect");
    widgets[28] = new (menuManagerSourcePath, 497, 1) Widgets::GameSetting();
    widgets[29] = new (menuManagerSourcePath, 498, 1) Widgets::BlackBox();
    widgets[30] = new (menuManagerSourcePath, 499, 1) Widgets::ConfirmPayment();
    widgets[33] = new (menuManagerSourcePath, 501, 1) Widgets::DemoBuy();
    widgets[34] = new (menuManagerSourcePath, 502, 1) Widgets::BackgroundDemoBuy();

    menuFX->RegisterState(new (menuManagerSourcePath, 506, 1) Menus::MainMenu(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 508, 1) Menus::Map(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 510, 1) Menus::ServiceMissions(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 511, 1) Menus::ServiceWeaponShop("ServiceWeaponShop"), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 512, 1) Menus::ServiceCarRental("ServiceCarRental"), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 513, 1) Menus::ServiceCorruption(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 515, 1) Menus::OptionVolumes(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 516, 1) Menus::OptionControls(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 517, 1) Menus::OptionLanguage(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 518, 1) Menus::OptionGameSettings(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 520, 1) Menus::InfoHelp(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 521, 1) Menus::InfoAbout(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 522, 1) Menus::InfoAchievements(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 523, 1) Menus::InfoStatistics(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 524, 1) Menus::Confirm("Confirm"), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 525, 1) Menus::Achievement(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 526, 1) Menus::BlockingTutorial(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 527, 1) Menus::Tutorial("Tutorial"), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 528, 1) Menus::InGameWeaponShop(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 529, 1) Menus::InGameCarRental(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 530, 1) Menus::CarRepair(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 531, 1) Menus::CopBribe(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 532, 1) Menus::Minisave(), "dummy");
    menuFX->RegisterState(new (menuManagerSourcePath, 533, 1) Menus::Splash(), "dummy");

    for (int index = 0; index < TextCount; ++index)
        setText(static_cast<eText>(index), -1, 0);

    RenderFX* renderFX = menuFX;
    gameswf::array<gameswf::character*>& flushTexts =
        renderFX->FindCharacters(renderFX->GetFlashRoot(), "flush_text", 0);
    for (int index = 0; index < flushTexts.size(); ++index)
        menuFX->RegisterDisplayCallback(flushTexts[index], FlushTextCallback, menuFX->GetRoot());
    hideDialogArrow();
    gameswf::register_as_native_function("chapterIntroEndCallback", chapterIntroEndCallback);
    MenuManager::getInstance()->chapterIntroState = 3;
}
