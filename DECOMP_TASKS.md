# Function research registry

Record active ownership before parallel work. A symbol has one active
owner. The coordinator updates assignments and reviews submitted evidence.

The following completed experiments are in open PR #8 and are outside the
current main-branch progress until merged.

| Symbol | Retail symbol value | Source | Owner | Status | Evidence |
| --- | --- | --- | --- | --- | --- |
| Vehicle::getLeftEjectAnimation() | 0x346511 | Vehicle.cpp | none active | REVIEW | PR #8, four matched body bytes |
| Vehicle::getRightEjectAnimation() | 0x346515 | Vehicle.cpp | none active | REVIEW | PR #8, four matched body bytes |

[PR #8](https://github.com/OpenGangstar/gangstar-mv-decomp/pull/8) records
the selected accessor pair. Return types, complete class layout and unwind
metadata remain unresolved. Other functions are unassigned.

Use AVAILABLE, ASSIGNED, IN_PROGRESS, REVIEW, COMPLETED and BLOCKED as
workflow statuses. These statuses describe research work. Game match credit
comes from verified evidence and generated progress.
