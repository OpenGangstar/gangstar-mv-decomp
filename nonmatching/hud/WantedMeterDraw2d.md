# WantedMeter::draw2d research

Miami Thumb `_ZNK11WantedMeter6draw2dEv` at `0x2bfdad`, 40 bytes. Adapted from WCH
`src/game/missions/WantedMeter.cpp:64` (69988911f45f44aa0abe5305ed57be7161e1d984).
Flags: the usual Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
-fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing). External calls: WantedLevelManager::getInstance,
AnimObject::Draw.

The only difference from retail is the instruction at +0x22. Retail has `cmp r4, r6`
(0x42b4, counter first) and the candidate has `cmp r6, r4` (0x42a6), each followed by a
signed loop branch. Every other byte matches. Writing the condition as `i < level` or
`level > i` produces the same bytes. This is the same counter/bound orientation problem
as CHudManager::hide (see CHudManagerHide.md). WantedMeter::update in the same Miami file
verifies EXACT (unit hud-wanted-meter).

Attempts: 3 (the third, a guarded do-while like the one that matched CHudManager::hide, gave the same bytes). Next hypothesis: the loop shape (a do-while, a pointer-based iterator) or
the type of the count (for example a short or char field) may control which operand
GCC 4.4 puts first.
