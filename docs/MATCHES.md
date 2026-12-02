# Verified function matches

## Vehicle::getLeftEjectAnimation()

The retail symbol is _ZN7Vehicle21getLeftEjectAnimationEv. Its symbol
value is 0x346511, with the Thumb marker. Instructions occupy four bytes
starting at 0x346510 and return the constant 147.

The definition is in src/game/vehicles/Vehicle.cpp. The declaration is
partial and layout-independent because the function does not access this.
The retail mangling omits the return type. A 32-bit integer return is
sufficient for the tested ABI, while the original enum or signedness
remains unestablished.

The configured vehicle-left-eject-animation unit uses GCC 4.4.0 with
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables.
Disabling unwind metadata permits an isolated link without a personality
routine. These flags establish this function's bytes. They do not recover
the original translation unit's exception settings or unwind metadata.

Verification through python -m tools build reports:

```text
OK _ZN7Vehicle21getLeftEjectAnimationEv: 4 bytes at 0x346511 (compiled and linked)
```

Objdiff 3.8.1 reports 100.0 percent for this symbol. The configured verifier
also verifies size, instruction mode, absence of overlapping relocations,
and the linked bytes at the retail address. Retained annotated assembly
is analysis evidence, independent of progress accounting.

This follows the compile, compare, iterate and rebuild procedure described
in the [OpenRAC contribution guide](https://github.com/OpenRAC/rac1-decomp/blob/main/CONTRIBUTING.md).

## Vehicle::getRightEjectAnimation()

The follow-up target is _ZN7Vehicle22getRightEjectAnimationEv, symbol value
0x346515, with four Thumb instruction bytes at 0x346514. Inspection shows
that it returns 147, the same value as the left accessor. The value is
taken from this function's retail instructions.

Both definitions compile in the existing vehicle-left-eject-animation
verification unit with the same flags. The historical unit name is retained
to preserve the existing comparison configuration. Adding the second
definition must preserve the first match.

The recorded comparison is:

```text
OK _ZN7Vehicle21getLeftEjectAnimationEv: 4 bytes at 0x346511 (compiled and linked)
OK _ZN7Vehicle22getRightEjectAnimationEv: 4 bytes at 0x346515 (compiled and linked)
```

Objdiff 3.8.1 reports 100.0 percent for each symbol. The precise enum type,
full class layout and original unwind metadata remain unresolved for this
pair. These isolated function-body matches account for eight game-code
bytes in total.

## Cross-game verification of the eject-animation accessors

The pinned West Coast Hustle checkout at
`69988911f45f44aa0abe5305ed57be7161e1d984` has both mangled names. The
West Coast Hustle to Miami binary comparison classifies each as
`symbol`. West Coast Hustle's Thumb bodies are 14 bytes and both
have a direct call to `Vehicle::isLowVehicle()` at body offset +4.
Miami's Thumb bodies are four bytes and have no call. This pair
establishes shared names with different implementations.

In a clean checkout of that West Coast Hustle revision, GCC 4.2.1 and the
`vehicle-cleanup` manifest compiled and linked the existing definitions.
`python -m tools.build --baselib PATH_TO_LIBSANANGELES vehicle-cleanup`
reported these two lines from the complete passing unit:

```text
OK  _ZN7Vehicle22getRightEjectAnimationEv  0x00308f95  14 bytes
OK  _ZN7Vehicle21getLeftEjectAnimationEv  0x00308fa5  14 bytes
```

The independent Miami build with GCC 4.4.0 gives the four-byte results
above. Both builders checked their own SHA-256-pinned retail images.
The two existing Miami definitions account for the same eight verified
game-code bytes recorded before this comparison.
