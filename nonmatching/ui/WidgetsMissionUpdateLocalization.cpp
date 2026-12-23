// Nonmatching fragment for src/game/ui/menus/MenuWidget.cpp (tu-menu-widget); see the note of the
// same name. Add the declarations to the classes named in the comments, then the function.

class Script;

// Partial view: only the script of the saved mission is used here.
struct MiniSave {
    unsigned char unknown0[28];
    Script* script;  // +28
};

// class SaveGame:
    MiniSave* GetMiniSave();
// class Script:
    int getMissionID() const;

namespace Structs {
struct Mission {
    int cashReward;        // +0
    unsigned char unknown4[8];
    const char* npcIcon;   // +12
    int unknown16;
    int locationId;        // +20
    unsigned char unknown24[12];
    int objectiveId;       // +36
    int typeId;            // +40
};
}  // namespace Structs

// class Mission:
    Structs::Mission* mission(int index) const;
    int getState() const;

enum { MISSION_TEXT_NONE = 0x1054 };

static const char missionStartPath[] = "widgetMission.btnStartMission";                   // 0x5c4894
static const char missionAbortPath[] = "widgetMission.btnAbortMission";                   // 0x5c48b4
static const char missionIconPath[] = "widgetMission.iconNPC";                            // 0x5c48d4
static const char missionObjectivePath[] = "widgetMission.txtObjective";                  // 0x5c48ec
static const char missionStartTextPath[] = "widgetMission.btnStartMission.text";          // 0x5c4908
static const char missionAbortTextPath[] = "widgetMission.btnAbortMission.text";          // 0x5c492c
static const char missionLocationValuePath[] = "widgetMission.txtLocationValue";          // 0x5c4950
static const char missionTypeTitlePath[] = "widgetMission.txtTypeTitle";                  // 0x5c4970
static const char missionTypeValuePath[] = "widgetMission.txtTypeValue";                  // 0x5c498c
static const char missionCashTitlePath[] = "widgetMission.txtCashRewardTitle";            // 0x5c49a8
static const char missionCashValuePath[] = "widgetMission.txtCashRewardValue";            // 0x5c49cc
static const char missionNobodyIcon[] = "Nobody";                                         // 0x5c49f0
static const char missionIconQuestionPath[] = "widgetMission.iconNPC.question";           // 0x5c49f8
static const char missionMessagePath[] = "widgetMission.txtMessage";                      // 0x5c350c
static const char missionLocationTitlePath[] = "widgetMission.txtLocationTitle";          // 0x5c3534
static const char questionMark[] = "?";                                                   // 0x5d4918

void Widgets::Mission::UpdateLocalization()
{
    MenuWidget::UpdateLocalization();
    StringManager* strings = Application::GetInstance()->GetStringManager();
    ::Mission* missions = StoryManager::getInstance()->currentMission;
    const bool abortable = missions->getState() == 4;
    renderFX->SetVisible(missionMessagePath, false);
    SaveGame save;
    missions->getState();

    Structs::Mission* data = 0;
    int startTextId;
    if (save.MiniSaveExists() && script == save.GetMiniSave()->script) {
        data = missions->mission(save.GetMiniSave()->script->getMissionID());
        startTextId = 0x1046;
    } else if (startedScript == script && script
               && (missions->failureCount() > 0 || missions->getState() == 4)) {
        data = missions->mission(script->getMissionID());
        startTextId = 0x1044;
    } else {
        if (script)
            data = missions->mission(script->getMissionID());
        startTextId = 0x1043;
    }

    int locationId = MISSION_TEXT_NONE;
    int objectiveId = MISSION_TEXT_NONE;
    int cashReward = 0;
    int typeId = MISSION_TEXT_NONE;
    const char* npcIcon = emptyText;
    if (data) {
        renderFX->SetEnabled(missionStartPath, true);
        objectiveId = data->objectiveId;
        locationId = data->locationId;
        typeId = data->typeId;
        cashReward = data->cashReward;
        npcIcon = data->npcIcon;
    }
    available = objectiveId != MISSION_TEXT_NONE;

    renderFX->SetVisible(missionAbortPath, abortable);
    renderFX->SetVisible(missionStartPath, available);
    renderFX->SetVisible(missionIconPath, available);
    renderFX->SetVisible(missionObjectivePath, available);
    renderFX->SetVisible(missionObjectivePath, available);
    if (available) {
        renderFX->SetText(missionStartTextPath, strings->getString(startTextId), true);
        renderFX->SetText(missionAbortTextPath, strings->getString(0x1045), true);
        renderFX->SetText(missionObjectivePath, strings->getString(objectiveId), true);
        renderFX->SetText(missionLocationTitlePath, strings->getString(0x1047), true);
        renderFX->SetVisible(missionLocationTitlePath, true);
        renderFX->SetVisible(missionLocationValuePath, true);
        renderFX->SetText(missionLocationValuePath, strings->getString(locationId), true);
        renderFX->SetVisible(missionTypeTitlePath, true);
        renderFX->SetText(missionTypeTitlePath, strings->getString(0x1048), true);
        renderFX->SetVisible(missionTypeValuePath, true);
        renderFX->SetText(missionTypeValuePath, strings->getString(typeId), true);
        renderFX->SetVisible(missionCashTitlePath, true);
        renderFX->SetText(missionCashTitlePath, strings->getString(0x104b), true);
        renderFX->SetVisible(missionCashValuePath, true);
        renderFX->SetText(missionCashValuePath, strings->formatAmount(cashReward, false, true), true);
        if (strcmp(npcIcon, missionNobodyIcon) == 0)
            renderFX->SetText(missionIconQuestionPath, questionMark, false);
        else
            renderFX->SetText(missionIconQuestionPath, emptyText, false);
        renderFX->GotoFrame(missionIconPath, npcIcon, false);
    }
}
