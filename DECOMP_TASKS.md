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
| Vehicle::getMarkerType() | 0x335c61 | Vehicle.cpp | coordinator | REVIEW | six verified body bytes |
| World::GetGameObjectByName(GameObject**, int&, char const*) | 0x2b4509 | World.cpp | coordinator | REVIEW | four verified body bytes |

[PR #8](https://github.com/OpenGangstar/gangstar-mv-decomp/pull/8) records
the selected accessor pair. Return types, complete class layout and unwind
metadata remain unresolved. Other functions are unassigned.

Use AVAILABLE, ASSIGNED, IN_PROGRESS, REVIEW, COMPLETED and BLOCKED as
workflow statuses. These statuses describe research work. Game match credit
comes from verified evidence and generated progress.
