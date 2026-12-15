// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:1710. See src/game/world/WCH-LICENSE.txt.
// Provenance: Codex pool C1 source ui_next_63/menu-settext-c1/MenuManagerSetText.cpp
// (sha256 3035ecce...). This is attempt A6 (see MenuManagerSetText.md): nested
// visibility-first counter update and characters[slot] reloads, built with
// -fno-tree-pre. Nonmatching: 1140 vs 1132 bytes.


// Isolated 32-bit views for this overload. Offsets describe the Miami accesses.
// Reconcile with other partial definitions before combining translation units.
namespace gameswf {

void free_internal(void* memory, unsigned int size);

class tu_string {
public:
    explicit tu_string(const char* text);

    ~tu_string()
    {
        if (prefix[0] == -1)
            free_internal(storage, allocationSize);
    }

private:
    signed char prefix[8];
    unsigned int allocationSize;
    void* storage;
    unsigned int unknown16;
};

// The key occupies one tu_string in the observed frame. Composition models
// the complete-object constructor call without assuming original inheritance.
struct tu_stringi {
    explicit tu_stringi(const char* name) : key(name) {}
    tu_string key;
};

class as_value {
public:
    as_value() : unknown0(0), type(0) {}
    ~as_value() { drop_refs(); }

    double to_number() const;
    void set_double(double number);

private:
    void drop_refs();

    unsigned char unknown0;
    unsigned char type;
    unsigned char unknown2[2];
    unsigned int payload[2];
};

class character;

// Slots are relative to the vptr address point. The actual receiver subtype
// and return types are unresolved. Neither result is used by this overload.
struct MemberMethods {
    void (*unknown[7])();
    void (*setMember)(character*, const tu_stringi&, const as_value&);
    void (*getMember)(character*, const tu_stringi&, as_value*);
};

class character {
public:
    const MemberMethods* methods;
    unsigned char unknown4[0xab - 4];
    unsigned char visible;
};

}

class RenderFX {
public:
    gameswf::character* Find(const char* path);
};

class MenuManager {
public:
    // Descriptive slot names inferred from the switch strings.
    enum eText {
        CarName, Copyright, CutsceneDialog, CutsceneSkipButton,
        FailureEvent, FailureCause, FailureTouchScreen, LoadingTitle,
        LoadingPerc, MissionObjective, NewMissionObjective, MissionCompleted,
        MissionTitle, RaceTimer, SplashTouchScreen, SplashMoreGames, Timer,
        Warning, Disclaimer, RacePosition, ChrName1, ChrName2, LoadingCinema
    };

    bool setText(eText slot, const char* text, int* outHeight);

private:
    void setMenuFXText(gameswf::character*, const char*, bool, bool);

    unsigned char unknown0[0xb4];
    RenderFX* menuFX;
    unsigned char unknownB8[8];
    int textIds[23];
    const char* texts[23];
    gameswf::character* characters[23];
    int visibleTexts;
    unsigned char unknown1D8[12];
    int dialogY;
};

bool MenuManager::setText(eText slot, const char* text, int* outHeight)
{
    if (static_cast<unsigned int>(slot) > LoadingCinema)
        return false;

    if (!characters[slot]) {
        switch (slot) {
        case CarName:
            characters[CarName] = menuFX->Find("Texts.txtCarName");
            break;
        case Copyright:
            characters[Copyright] = menuFX->Find("Texts.txtCopyright");
            break;
        case CutsceneDialog:
            characters[CutsceneDialog] = menuFX->Find("Texts.txtCutsceneDialog");
            // The initial Y read precedes the common null check in Miami.
            if (dialogY == -1) {
                gameswf::as_value initialY;
                gameswf::character* dialog = characters[CutsceneDialog];
                dialog->methods->getMember(dialog, gameswf::tu_stringi("_y"), &initialY);
                dialogY = static_cast<int>(initialY.to_number());
            }
            break;
        case CutsceneSkipButton:
            characters[CutsceneSkipButton] = menuFX->Find("Texts.txtCutsceneSkipButton");
            break;
        case FailureEvent:
            characters[FailureEvent] = menuFX->Find("Texts.txtFailureEvent");
            break;
        case FailureCause:
            characters[FailureCause] = menuFX->Find("Texts.txtFailureCause");
            break;
        case FailureTouchScreen:
            characters[FailureTouchScreen] = menuFX->Find("Texts.txtFailureTouchScreen");
            break;
        case LoadingTitle:
            characters[LoadingTitle] = menuFX->Find("Texts.txtLoadingTitle");
            break;
        case LoadingPerc:
            characters[LoadingPerc] = menuFX->Find("Texts.txtLoadingPerc");
            break;
        case MissionObjective:
            characters[MissionObjective] = menuFX->Find("Texts.txtMissionObjective");
            break;
        case NewMissionObjective:
            characters[NewMissionObjective] = menuFX->Find("Texts.txtNewMissionObjective");
            break;
        case MissionCompleted:
            characters[MissionCompleted] = menuFX->Find("Texts.txtMissionCompleted");
            break;
        case MissionTitle:
            characters[MissionTitle] = menuFX->Find("Texts.txtMissionTitle");
            break;
        case RaceTimer:
            characters[RaceTimer] = menuFX->Find("Texts.txtRaceTimer");
            break;
        case SplashTouchScreen:
            characters[SplashTouchScreen] = menuFX->Find("Texts.txtSplashTouchScreen");
            break;
        case SplashMoreGames:
            characters[SplashMoreGames] = menuFX->Find("Texts.txtSplashMoreGames");
            break;
        case Timer:
            characters[Timer] = menuFX->Find("Texts.txtTimer");
            break;
        case Warning:
            characters[Warning] = menuFX->Find("Texts.txtWarning");
            break;
        case Disclaimer:
            characters[Disclaimer] = menuFX->Find("Texts.txtDisclaimer");
            break;
        case RacePosition:
            characters[RacePosition] = menuFX->Find("Texts.txtRacePosition");
            break;
        case ChrName1:
            characters[ChrName1] = menuFX->Find("Texts.txtChrName1");
            break;
        case ChrName2:
            characters[ChrName2] = menuFX->Find("Texts.txtChrName2");
            break;
        case LoadingCinema:
            characters[LoadingCinema] = menuFX->Find("Texts.txtLoadingCinema");
            break;
        }
    }

    gameswf::character* character = characters[slot];
    if (!character)
        return false;

    // Retail tests visibility before the text pointer on both arms.
    if (character->visible) {
        if (!text)
            --visibleTexts;
    } else if (text) {
        ++visibleTexts;
    }

    // Retail reloads the cached pointer after the counter store.
    characters[slot]->visible = text != 0;
    texts[slot] = text;
    if (!text)
        return true;

    setMenuFXText(characters[slot], text, true, false);
    gameswf::as_value value;
    if (outHeight || slot == CutsceneDialog) {
        gameswf::character* field = characters[slot];
        field->methods->getMember(field, gameswf::tu_stringi("textHeight"), &value);
        int height = static_cast<int>(value.to_number());
        if (outHeight)
            *outHeight = height;

        if (slot == CutsceneDialog) {
            height += 4;
            if (outHeight)
                *outHeight = height;

            // Miami uses different limits for testing fit and placing the dialog.
            const int y = height > 320 - dialogY ? 314 - height : dialogY;
            value.set_double(y);
            gameswf::character* dialog = characters[slot];
            dialog->methods->setMember(dialog, gameswf::tu_stringi("_y"), value);
        }
    }
    return true;
}
