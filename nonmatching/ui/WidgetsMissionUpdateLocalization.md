# Widgets::Mission::UpdateLocalization (nonmatching)

Source: [WidgetsMissionUpdateLocalization.cpp](WidgetsMissionUpdateLocalization.cpp), a fragment for the
`tu-menu-widget` unit. Adapted from West Coast Hustle's MenuWidget.cpp.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN7Widgets7Mission18UpdateLocalizationEv` | 0x36181c | 876 | 876 B, `non_reloc_diff=10` |

`tryunit --measure` figures; nothing here was linked. The remaining bytes are register choices and order in
two places: the loads of the mission record (retail reads +20, +36, +0, +40, +12) and the copies of the
0x1054 default into the same variables (retail: +40, +20, +36).

Attempts: 25 compiled candidates, over the limit of six. After the first one, a sweep changed only the
order of the five record assignments or of the five declarations. Do not repeat that sweep; a further try
needs a different idea, for example a default record instead of five separate defaults.

## Diagnosis r20-regs1: proposal ready (not compiled)

The saved fragment was inserted verbatim in `MenuWidget.cpp` and compiled with dumps. It gives 876 bytes and the
ten differing bytes, in two independent places. No changed form was compiled.

1. *Record loads, +0x9c to +0xa5.* After the first two loads the scheduler has no choice left: each load waits for
   the previous spill, so the rest follow the source order. GCC loads +40 then +0; retail loads +0 then +40. The source
   order is therefore `cashReward` before `typeId`. The scratch registers alternate r2, r3 with the position, so
   they follow.
2. *Default copies, +0x280 and +0x282.* The copies on the edge to the PHI nodes are emitted in reverse PHI order, and
   the PHI order is the declaration order of the variables. Retail writes `locationId` before `objectiveId`, so
   `objectiveId` is declared first.

**Proposed change**, both edits together:

```cpp
    int objectiveId = MISSION_TEXT_NONE;
    int locationId = MISSION_TEXT_NONE;
    int cashReward = 0;
    int typeId = MISSION_TEXT_NONE;
    const char* npcIcon = emptyText;
    if (data) {
        renderFX->SetEnabled(missionStartPath, true);
        objectiveId = data->objectiveId;
        locationId = data->locationId;
        cashReward = data->cashReward;
        typeId = data->typeId;
        npcIcon = data->npcIcon;
    }
```

Declarations and assignments then have the same order, which is also the more natural source. The earlier
sweep, as described above, changed one of the two orders at a time and does not mention this combination.

**Prediction:** 876 bytes, no differing non-relocation bytes. The spill slots stay: `cashReward` and `locationId`
tie in frequency (1387), and `locationId` keeps the higher register number after the exchange. Confidence
about 85%. Risk: a small change of the allocation order through the exchanged register numbers.
