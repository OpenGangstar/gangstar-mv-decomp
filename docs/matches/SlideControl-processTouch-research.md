# SlideControl::processTouch(long): research proposal

Status: researched, source body proposed below, not compiled or matched.
No configured unit, evidence hash, objdiff percentage or progress credit is
added. The coordinator reserved compilation resources and requested research
only. This document does not claim a near match from an unrun compiler.

The pinned Miami symbol `_ZN12SlideControl12processTouchEl` is Thumb
0x2be241, 668 bytes (648 bytes of code plus a 20-byte literal pool).
Its complete symbol bytes have SHA-256
`c9e8bb15cd0a0d362b81eb6a9e53040a326a833c19b38fc5d12d54084eeeb589`.
Addresses below are retail addresses unless explicitly marked Ghidra.
Ghidra imports the image with an additional 0x10000 address bias.

## Evidence and reference

Actual Ghidra MCP requests retrieved function metadata, disassembly,
decompilation, memory, incoming references, calls and every listed
instruction's outgoing references. Related context included both
constructors, reset, release, the adjusting thunk, screen scale accessor,
touch-point accessors and raw touchscreen/event/SlideControl vtables.
Local raw evidence is in build/slidecontrol-touch-mcp-context.json and
build/slidecontrol-touch-related-mcp.json; these contain analysis output,
not distributable input binaries. A complete independent Capstone decode
of the MCP memory is in build/slidecontrol-touch-full-decode.txt.

Ghidra incorrectly treats __aeabi_fsub as nonreturning: its function body
contains only 588 bytes and omits the 60 bytes at Ghidra
0x2ce2c4..0x2ce2ff. Its decompiler consequently truncates the absolute
coordinate branch. The raw MCP memory and independent decode recover
that branch; neither source reconstruction nor size should follow the
truncated pseudocode. Proposed database correction, for coordinator review
only: fix floating-helper return signatures/nonreturn metadata, then
reanalyze this body. No database annotation or analysis was written.

The exact helper entry is Ghidra0x0028e8a4 (retail ARM PLT0x0027e8a4).
MCP currently reports its signature as `undefined __aeabi_fsub(void)`,
unknown calling convention, thunk=true. Its 12-byte ARM PLT body is
`03c68fe2 f5ca8ce2 80f4bce5`: form r12 from PC, add0xf5000, then
load pc through the GOT slot. It is a dispatch stub, not an arithmetic
implementation; the bad imported signature should not define source types.
At Ghidra0x002ce2c0 bytes `c0 f7 f0 ea` call that helper using BLX.
The complete memory immediately continues at0x002ce2c4 with
`39 1c` (r1=scaleX), then0x002ce2c6 `c0 f7 f6 ee` calls
__aeabi_fdiv, then0x002ce2ca `c0 f7 64 eb` calls __aeabi_f2iz;
the resulting x goes into r10. A second __aeabi_fsub call appears at
0x002ce2ea (`c0 f7 dc ea`), followed by scaleY division and conversion
at0x002ce2f0/0x002ce2f4. This is static call-site continuation evidence
for a returning arithmetic helper; no runtime execution was performed.
The MCP supports set_function_prototype(function_address, prototype),
but no such write was attempted. Correct argument/return conventions and
any stale nonreturn flag require coordinator review before reanalysis.

The verified WCH reference is src/game/ui/SlideControl.cpp and .h at
69988911f45f44aa0abe5305ed57be7161e1d984. Its processTouch symbol is
0x32b665 and is also 668 bytes. Its flags, clamp, axis direction and event
logic provide useful names and structure. Equal size does not establish
equal behavior: Miami adds screen scaling, uses the touchscreen singleton,
has a larger inherited prefix and different touch-point layout, silently
returns for invalid touches, and tests visibility again after dispatch.
The reference invalid-touch printf/string is absent from Miami's target.

The proposed body below is reconstructed from Miami instructions with WCH
as a semantic/name reference. Reference repository license is MIT; its
notice is retained in src/game/rendering/WCH-LICENSE.txt. Any later direct
transfer of WCH declarations must retain that attribution. Proprietary
source provenance is not asserted.

## Layout and dependencies

Both Miami constructors at 0x2be4dd and 0x2be7c1 establish the primary
vptr at 0, secondary vptrs at 4 and 8, mode at 104, cleared floats at
108/112/116/120/124, direction bytes at 128/129 and handle frame at 132.
They set byte130 according to mode and derive bounds from sprite modules.
Only this observed layout is justified; inherited fields before88 are
not reconstructed here.

| Field | Offset | Evidence |
|---|---:|---|
| flags | 12 | word loads/tests and conditional OR2 in target; reset clears2 |
| minimumX/maximumX | 88/92 | signed clamp comparisons; constructor stores |
| minimumY/maximumY | 96/100 | signed clamp comparisons; constructor stores |
| mode | 104 | constructor parameter store, target tests0/1, release test |
| distance | 108 | soft-float ratios/1.0 stored, reset zero |
| xOffset/yOffset | 112/116 | signed-int-to-float conversion, reset/release zero |
| knobCenterX/Y | 120/124 | constructor geometric conversion; fmul/fsub in target |
| upward/rightward | 128/129 | byte stores0/1, event byte payload loads |
| relativeTouch | 130 | byte test, constructor sets true for mode0 |

The name relativeTouch describes observed behavior; WCH calls this byte
horizontal. It chooses delta-from-first versus absolute-center input,
independently of subsequent mode tests. Mode0 selects horizontal events;
mode1 suppresses x. Other values follow the observed conditional flow,
without inventing additional enum meanings.

TouchScreenBase's vptr slots +0x40/+0x44 are getTouchPoint/getFirstTouchPoint.
Raw base and Android vtables confirm those slots; base implementations at
0x36766d/0x367691 return object-relative record pointers, with record stride56.
The target reads signed halfword x/y at returned pointer+4/+6; the leading
four bytes are opaque. It checks only the current pointer for null before
using the first pointer in relative mode. No extra bounds/null checks
should be inserted into a byte-matching reconstruction.

| Dependency | Retail code/data address | Use |
|---|---|---|
| Application::GetInstance | Thumb0x282409 | called before visibility test |
| Application::GetScreenScaleFactors(float&,float&) const | Thumb0x2836e9 | writes float scales; inspected implementation divides screen dimensions by constants |
| TouchScreenBase::s_touchScreenBase | 0xaa9390 | GOT0x6740dc, current/first virtual calls |
| EventManager::s_eventManager | 0xaab020 | GOT0x67408c |
| EventManager::raise | Thumb0x370ffd | immediate stack event dispatch |
| EvLeftRightStickMove vtable | 0x643008 | GOT0x674f4c, address point+8 |
| EvUpDownStickMove vtable | 0x643020 | GOT0x6765c8, address point+8 |
| __aeabi_i2f | ARM PLT0x27ed90 | signed coordinate/bound conversions |
| __aeabi_fmul | ARM PLT0x27f18c | absolute-center scale multiplication |
| __aeabi_fsub | ARM PLT0x27e8a4 | absolute-center subtraction |
| __aeabi_fdiv | ARM PLT0x27f0b4 | scale and extent divisions |
| __aeabi_fcmpgt | ARM PLT0x27e838 | horizontal fraction sign test |
| __aeabi_f2iz | ARM PLT0x27e994 | truncate scaled coordinates to signed int |

Each event is a 16-byte stack object: vptr0, id4 (9 horizontal or11
vertical), direction bool8, float distance12. Padding is not explicitly
written. No event constructor/destructor is called out of line by this
target. Stack use is80 bytes including saved registers. No strings,
jump tables or other direct dependencies occur in the complete code.
Virtual dispatch remains dynamic: inspecting the base/Android vtables does
not prove every possible runtime subclass implementation.

SlideControl's 124-byte vtable contains the target at table+48 (primary
address point+40),
and its secondary table for this-8 points to the ARM thunk at0x2be22c.
The thunk performs this-=8 and enters this target; no separate source
or matching credit for the thunk is proposed.

## Proposed C++ body

This is a readable source proposal, not a complete ABI header or verified
translation unit. Names in the preceding layout table are assumed members;
TouchPoint denotes the partial +4/+6 layout above. APIs/event types require
coordinator-owned declarations before compilation. Floating expressions
retain retail evaluation order. In particular the absolute coordinates
are truncated after subtraction AND division, and offset conversions occur
after event dispatch, as in the instructions.

```cpp
void SlideControl::processTouch(long touch)
{
    float scaleX = 0.0f, scaleY = 0.0f;
    Application::GetInstance()->GetScreenScaleFactors(scaleX, scaleY);
    if (!(flags & 1))
        return;

    TouchScreenBase* screen = TouchScreenBase::s_touchScreenBase;
    const TouchPoint* current = screen->getTouchPoint(touch);
    if (!current)
        return;
    const TouchPoint* first = screen->getFirstTouchPoint(touch);

    int x, y;
    if (relativeTouch) {
        x = static_cast<int>(static_cast<float>(current->x - first->x) / scaleX);
        y = static_cast<int>(static_cast<float>(current->y - first->y) / scaleY);
    } else {
        x = static_cast<int>((static_cast<float>(current->x) - scaleX * knobCenterX) / scaleX);
        y = static_cast<int>((static_cast<float>(current->y) - scaleY * knobCenterY) / scaleY);
    }

    const int selectedMode = mode;
    if (selectedMode == 0)
        y = 0;
    if (selectedMode == 1 || !x) {
        if (!y)
            return;
        x = 0;
    }

    int outputX = x, outputY = y;
    if (selectedMode == 0) {
        if (x < 0) {
            rightward = false;
            const int limit = minimumX;
            if (-x > limit) {
                outputX = -limit;
                distance = 1.0f;
            } else {
                const float offset = static_cast<float>(x);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                distance = fraction > 0.0f ? fraction : -offset / extent;
            }
        } else {
            rightward = true;
            const int limit = maximumX;
            if (x > limit) {
                outputX = limit;
                distance = 1.0f;
            } else {
                const float offset = static_cast<float>(x);
                const float extent = static_cast<float>(limit);
                const float fraction = offset / extent;
                distance = fraction > 0.0f ? fraction : -offset / extent;
            }
        }
    } else if (y < 0) {
        upward = true;
        const int limit = minimumY;
        if (-y > limit) {
            outputY = -limit;
            distance = 1.0f;
        } else {
            distance = static_cast<float>(-y) / static_cast<float>(limit);
        }
    } else {
        upward = false;
        const int limit = maximumY;
        if (y > limit) {
            outputY = limit;
            distance = 1.0f;
        } else {
            distance = static_cast<float>(y) / static_cast<float>(limit);
        }
    }

    if (selectedMode == 0)
        EventManager::s_eventManager->raise(EvLeftRightStickMove(rightward, distance));
    else
        EventManager::s_eventManager->raise(EvUpDownStickMove(upward, distance));
    xOffset = static_cast<float>(outputX);
    yOffset = static_cast<float>(outputY);
    if (flags & 1)
        flags |= 2;
}
```

This proposal preserves unchecked zero extents/scales and signed negation
as observed, rather than imposing new behavior. Source-level integer
overflow and conversion edge cases still need compiler analysis. Field
names, complete inheritance, API return types and float behavior on NaNs
remain provisional beyond instruction-level observations.

## Verification support required

Current tools/build.py verify() rejects every relocation overlapping the
compiled symbol before comparison or linking. This target requires real
call and GOT relocations, so its current relocation-free verifier cannot
verify the proposed readable implementation. link_object() emits only
section placements for a single object; it has no external symbol/PLT
bindings, configurable retail GOT, event vtable placement or dependency
objects. No tool change is included in this assignment.

The WCH reference config/matches/sdk-startup-slidecontrol.json and
config/linker/SlideControlSdkStartup.ld show the relevant working model:
external Thumb symbols, absolute floating-helper/import bindings, event
vtables/destructors at retail addresses, retail-symbols.ld and a pinned GOT
layout. Its processTouch output section has a 668-byte extent assertion.
Its GCC4.2.1/ARMv5TE Thumb settings are evidence to investigate, not established
Miami compiler settings. Miami's own GCC4.4.0 must be tested independently.

Miami code establishes GOT base0x673b88 via literal0x3b591c at0x2be4c8.
The remaining four literals are0x554,0x504,0x13c4,0x2a40, selecting the
singleton/event-vtable slots above. Any link harness must reproduce these
literal values and resolved branch encodings, with correct ARM/Thumb bits
and no unintended veneers. Retail dynamic relocations and Ghidra's biased
memory contents must not be confused with original on-disk pointer words.

Required proof before match credit:

1. Compile the bounded source with established Miami compiler/flags and
   inspect the complete object relocation table and function size.
2. Verify all nonrelocated object bytes plus relocation types, targets,
   addends and offsets against an independently established dependency map;
   retain the full object, rather than patching compiler instructions.
3. Link at0x2be240 with reviewed absolute dependencies, correctly typed
   Thumb functions, event vtables and exact retail GOT layout. Assert both
   code/pool extent and each dependency placement.
4. Compare all668 linked bytes against the pinned retail symbol, including
   the literal pool, using original file bytes. Check no unresolved or
   unexpected text relocation remains. Record exact hashes and objdiff
   evidence with relocation-aware target objects.
5. Keep function credit zero until both object-level relocation-aware
   verification and linked byte equality pass. Approximate objdiff alone
   is insufficient.

No candidate compiler iterations were run and no unit/config files were
changed for this target. The next experiment is supporting this explicitly
bounded relocation-bearing link unit, then testing the body above.
