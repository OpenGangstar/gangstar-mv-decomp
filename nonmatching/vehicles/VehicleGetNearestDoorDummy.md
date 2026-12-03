# Vehicle::getNearestDoorDummy research

The selected Miami Thumb member is `_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE`
at `0x346d89`, with 260 bytes and 112 instructions. Fresh Ghidra MCP
memory agrees with the pinned retail ELF and retained listing. Ghidra
models 96 bytes and 45 instructions. The cause of the modeled-flow
cutoff remains unverified. The full call sequence has two Thumb BL
calls to the native absolute-position getter and 16 direct BLX calls
to four ARM floating-point PLT entries. There are no literal words or
computed calls in the selected body.

Miami passes the nontrivial by-value vector in writable caller storage.
Character::enterVehicle and Player::stopDrive each supply their stack
position result. The native absolute-position getter itself uses hidden
result storage in r0 and receiver in r1. The native Vehicle accessors,
grab and drop corroborate the borrowed left and right node pointers at
+336 and +340. The routine clears the incoming Z before checking the
left node. It reads the left position and clears its Z before checking
the right node. The right distance uses point Z squared and never reads
the returned right Z. Strict ordered less-than selects left; ties and
unordered distances select right. Complete SDK inheritance and unique
original local declarations remain unresolved.

The source adapts the matched WCH counterpart at Thumb `0x30b22d`
(228 bytes), from `Vehicle.cpp` and `Vector3.h` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. The counterpart uses the
same mangled signature after `irr` to `glitch` namespace normalization.
Its planar distance helper and nontrivial copy interface inform the
candidate. The Miami guards and call/dataflow details are independently
established. WCH provenance is pinned Git and ELF. The archive retains
the WCH MIT and Irrlicht notices.

| Probe | Selected bytes | Frame bytes | Raw objdiff per side | Observation |
| --- | ---: | ---: | ---: | --- |
| 1 | 258 | 44 | 65.94643% | Computes the right score first and emits `fcmpgt(right, left)`. |
| 2 | 262 | 44 | 78.90179% | Restores `fcmplt` and all 18 call roles in order. Loads right Y early and spills it. |
| 3 | 262 | 36 | 73.00893% | Restores the frame and direct return reloads. Loads right Y after the left score but before right X subtraction. |

Each compiler object ends with two `c046` alignment bytes outside the
selected symbol. The first collector rejected these bytes using the
exact retail suffix rule. A separate read-only audit confirms its
258-byte function and changed comparison helper. The original failure
receipt is preserved. The other two pass the original helper validator,
with call offsets and non-relocation bytes still different. Independent raw
objdiff compares each unchanged original against the same full 260-byte
retail reference. All three reference stages contain those 260 bytes
and have no relocation tables. The final mapping is Thumb at offset zero.
All six command terminals and twelve original command streams were verified.

The preserved source is byte-identical to candidate 2, which has the
highest actual raw score. Candidate 3 aligns more closely by call role:
83 exact non-call instruction pairs versus 42 for candidate 2, and the
36-byte frame matches retail. These diagnostics measure different aspects
of similarity. Neither establishes a match.

Candidate 3 changed only this block from the archived candidate 2.
Reversing the hunk recovers the named temporary from candidate 2.

```diff
-    const vector3d<float> rightPlanar(right.X, right.Y, 0.0f);
-    if (point.getDistanceFromSQ(left) < point.getDistanceFromSQ(rightPlanar))
+    if (point.getDistanceFromSQ(left)
+        < point.getDistanceFromSQ(vector3d<float>(right.X, right.Y, 0.0f)))
```

The bounded source pass is closed. All three compiler objects, source
revisions, and terminal records remain preserved. No active verification
unit was added, and the work earns zero game, data, dependency, or unit
credit.

## Reproduce candidate 2

Run from the Miami checkout with PowerShell. Set `$toolchain` to the pinned
WCH toolchain directory containing Android NDK r4b and the Cygwin runtime.
The archive contains the exact candidate 2 source bytes.

```powershell
$toolchain = 'C:/Users/Ethan/Documents/GitHub/OpenGangstar/games/gangstar-wch/toolchain'
$gccBin = Join-Path $toolchain 'android-ndk-r4b/build/prebuilt/windows/arm-eabi-4.4.0/bin'
$cygwinBin = Join-Path $toolchain 'cygwin32/bin'
$env:Path = "$gccBin;$cygwinBin;$env:Path"
New-Item -ItemType Directory -Path build -Force | Out-Null
& (Join-Path $gccBin 'arm-eabi-gcc.exe') -O2 -march=armv5te -mthumb -fPIC `
    -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables `
    -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing `
    -c 'nonmatching/vehicles/VehicleGetNearestDoorDummy.cpp' `
    -o 'build/vehicle-get-nearest-door-dummy-repro.o'
```

The historical probe compiled
`build/vehicle-nearest-door-dummy/candidate-2-inputs/src/game/vehicles/VehicleGetNearestDoorDummy.cpp`
relative to the worker checkout. Its raw source SHA-256 is
`df15c42dc3130849d22c2fd6080c11c7653702184adf634e6b143ecc6459640a`.
The retained original object SHA-256 is
`a583f69c29b4dc14091fc0bc73b6755c02e03b3526d3f9b301e341aaf9e8710a`.

Verified ABI and bounded-probe findings were appended to the live Miami
Ghidra entry comment. Readback preserved the full selected bytes, prototype,
calls, references and other modeled instruction comments. The edit receipt
has SHA-256 `b7de2a76d3fa43d1f9bccd34761641454157d3da9b2d94aef3c4f4c84f1ecd29`.
This verifies the running session only; persistence across restart remains
unverified.
