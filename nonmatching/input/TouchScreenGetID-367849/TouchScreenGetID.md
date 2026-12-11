# TouchScreenBase::getID(long) at `0x367849`

The Miami game-input symbol `_ZN15TouchScreenBase5getIDEl` has a 64-byte
Thumb extent. Its SHA-256 is
`72baa76e32d8a1fd136b926366d9faaa1be62ceae6e87d15fb2ca809ebaa5f29`.
One historical GCC compile produced all 64 bytes in the original object,
with zero byte differences, zero relocations and no other allocated
payload. This checkpoint verifies that retained object. It remains
unregistered and earns zero credit. A fresh compile, original-address
link and Objdiff comparison have yet to run for this checkpoint.
[Comparison metadata](GetID-comparison.json)

## Observed behavior and source limits

The receiver is in r0, the 32-bit external ID in r1, and the returned
index in r0. WCH supplies the `long` source spelling. Ghidra displays
the return as `int`, and the complete original type declaration remains
unknown.

The eight slots begin at receiver +8 and have a 56-byte stride. Each
slot's activity byte is at +44 and its 32-bit external ID at +48. The
lookup tests the ID before activity and returns the first matching index
even if that slot is inactive. On a miss it remembers the first inactive
slot and continues looking for a later ID match. The source keeps this
order and uses a partial layout that covers these accesses.

If a new ID arrives while all eight slots are active, `freeSlot` stays
at -1. The source then accesses outside the array. The retail machine
code produces an offset-zero store and returns -1 in that case. These
bytes establish the machine behavior. The C++ candidate has undefined
behavior on that path.

The inspected constructors clear point-presence and activity markers.
They leave the identifier lanes unwritten in the captured initialization
sequence. Cleanup writes a retired identifier, but the captured paths
do not prove that every ID lane is initialized before its first read.
The four Android wrappers check whether the screen is enabled and
accepting interaction. The four iPhone wrappers forward the lookup
result to their touch handlers. The GLF update path obtains a device
count and UID before processing events. None of the inspected paths
establishes either a free slot for every new ID or complete identifier
initialization before lookup.

## Provenance and reproduction

The fresh Miami capture used the pinned `libGangster2.so` at Ghidra
image base `0x10000`. Its 231 read-only responses cover 27 complete
ELF-backed function spans. The selected body contains 32 Thumb
instructions, nine observed direct callers, an export reference and no
direct callees or literal pool. The base vtable and the published
`TouchScreenBase::update` layout independently corroborate the slot
layout. [Verified update evidence](../../../docs/matches/TouchScreenBase-update.md)

The WCH reference is revision
`69988911f45f44aa0abe5305ed57be7161e1d984`, with the source and header
in `src/game/input/TouchScreenBase.cpp` and `TouchScreenBase.h`.
The same symbol matches all 68 bytes at WCH Thumb `0x34c599` in its
retained original and linked artifacts. The WCH Ghidra connection on
port 8083 was unavailable. WCH provenance comes from the pinned Git
objects, retained compiler and linked artifacts and WCH retail image.
The candidate's license comment records the path from its original
source directory. From this archive, the retained notice is at
[WCH MIT notice](../../../src/game/rendering/WCH-LICENSE.txt).

Use the pinned Android NDK r4b GCC 4.4.0 as `ARM_EABI_GCC` and a fresh
output directory. These are the retained invocation's flags in their
original order. Keep the source basename for the compiler's file symbol.

```sh
mkdir -p build/touch-screen-get-id-research
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections \
  -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables \
  -mtune=xscale -fno-strict-aliasing -c \
  nonmatching/input/TouchScreenGetID-367849/TouchScreenGetID.cpp \
  -o build/touch-screen-get-id-research/touch-screen-get-id.o
```

The retained 982-byte object has SHA-256
`2de8eba811bd2043f397f422c3a70177306384e3457086a921f672ccd5e02ba9`.
The compiler driver exited successfully after a recovered Cygwin fork
diagnostic. The diagnostic, invocation and original remain in the local
evidence archive. No external retry occurred.

Further work requires tracing initialization before the first lookup
and establishing the slot-capacity invariant for new IDs across the
caller families, or independent evidence for a defined readable model
of the full native behavior. Preserve the exact original and candidate
while that question remains open. Any later ordinary link and match
promotion still require the project gates.
