# Function research registry

Record active ownership before parallel work. A symbol has one active
owner. The coordinator updates assignments and reviews submitted evidence.

The following selected experiments were merged through PR #8 and are
included in current main-branch progress.

| Symbol | Retail symbol value | Source | Owner | Status | Evidence |
| --- | --- | --- | --- | --- | --- |
| Vehicle::getLeftEjectAnimation() | 0x346511 | Vehicle.cpp | none active | COMPLETED | PR #8, four matched body bytes |
| Vehicle::getRightEjectAnimation() | 0x346515 | Vehicle.cpp | none active | COMPLETED | PR #8, four matched body bytes |
| GS3DStuff::OptimizeHierarchy(glitch::scene::ISceneNode*) | 0x28eac5 | GS3DStuff.cpp | none active | COMPLETED | PR #13, four matched body bytes |
| Vehicle::getMarkerType() | 0x335c61 | Vehicle.cpp | none active | COMPLETED | PR #14, six verified body bytes |
| World::GetGameObjectByName(GameObject**, int&, char const*) | 0x2b4509 | World.cpp | none active | COMPLETED | PR #14, four verified body bytes |
| TouchScreenWin32 boundary getters (four) | 0x3682d9 through 0x3682e5 | TouchScreenWin32.cpp | none active | COMPLETED | PR #16, sixteen verified body bytes |
| HudElement flag queries (three) | 0x2b82fd, 0x2b8305, 0x2b8339 | HudElement.cpp | none active | COMPLETED | PR #18, 24 verified body bytes |
| HudElement flag setters (three) | 0x2b82f1, 0x2b830d, 0x2b8341 | HudElement.cpp | coordinator | REVIEW | docs/matches/HudElement-flags.md, 58 verified body bytes |

[PR #8](https://github.com/OpenGangstar/gangstar-mv-decomp/pull/8) records
the selected accessor pair. Return types, complete class layout and unwind
metadata remain unresolved. Other functions are unassigned.

Use AVAILABLE, ASSIGNED, IN_PROGRESS, REVIEW, COMPLETED and BLOCKED as
workflow statuses. These statuses describe research work. Game match credit
comes from verified evidence and generated progress.
