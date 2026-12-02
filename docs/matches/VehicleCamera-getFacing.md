# VehicleCamera::getFacing

`_ZNK13VehicleCamera9getFacingEv` at Thumb address `0x353f75` matches all 188 selected compiler-produced bytes after normal linking at the retail address. The first candidate uses `src/game/core/VehicleCameraGetFacing.cpp`, whose canonical LF SHA-256 is `e48ac9fa1d660885087abb70b799cda1317372e5c1afaa0bc75735f35d16dd35`. Only the selected function is eligible for code credit. Its helpers, vtables, class metadata and data receive no credit.

The strict verifier reports:

```text
OK _ZNK13VehicleCamera9getFacingEv: 188 bytes at 0x353f75 (object relocations validated; linked bytes exact)
```

The original compiler object SHA-256 is `8b976bf08ab6d3045885465c26b5c511e8e093e5c7142e0c4711f461b5fc9eda`; the normal linked ELF is `3f1074aa17e52550641ff58e0eac357469a46d7cc934a98bbe362ff702ac56e7`. The linked selected extent hashes to `5aefddc64f1d5f59488204551fe96652cbd3521e6407011ff99135f694aa2285`, equal to the complete pinned retail function. The raw selected hash is `6404b44904c5b2d02edd58c17cb7f783069139ed0669955e2dafff48d53979f7`; unresolved calls make it different from retail. Actual objdiff reports 92.710846% for the raw object and 100% for the normal linked output. The original object and linked ELF were not patched.

There is exactly one sized definition: a 188-byte GLOBAL/default Thumb function. Its 188-byte text section is the sole nonempty allocated section. There is no alignment tail, helper definition, vtable, RTTI or other allocated payload. All 11 original relocations are canonical REL10 calls and pass the current strict validator; the twelfth static call site is a genuine computed virtual call. The linked ELF has no relocations. The original object, target object, normal ELF, records, comparison, source hashes, full symbol/section/relocation proof and both actual objdiff reports remain under `build/vehicle-camera-facing/candidate-1/`.

The unchanged compiler invocation reported one transient Cygwin heap/fork failure and retried internally before completing with exit code zero. There was no manual candidate repeat, source edit or flag change. `invocation-provenance.json` records the terminal state and runtime message. `input-proof.json` pins the actual local compiler, assembler and linker executables, retail image, source, proposed settings, helper bindings and fresh captures. These are reproducibility inputs; they do not identify the original retail build toolchain.

Fresh full MCP selected memory equals the original ELF. Ghidra incorrectly treats fsub as nonreturning, so its generic function disassembly exposes only 28 instructions. Independent decoding covers all 188 bytes and 83 instruction starts, including the epilogue at selected offsets 176 through 186. Every start received a fresh read-only MCP xref query. The original `$t` mapping covers the complete symbol; there is no literal/data mapping or PC pool. The complete raw span and explicit tail references are authoritative. No Ghidra annotation was changed.

The incoming ABI is hidden return destination in r0 and const this in r1. Native code clears all three output words before testing the target member at this+4. A null target returns the zero vector; no scene-node guard is inserted. The non-null path obtains virtual GetPosition at primary slot 92, subtracts Camera position at bytes 8, 12 and 16, forms the cross product with up=(0,0,1), normalizes it, and copies the returned reference into the output. A nontrivial vector copy constructor preserves the 12-byte hidden-result convention. Fresh GetPosition and normalize contexts confirm the consumed ABI. Complete fresh Vehicle, Camera and VehicleCamera primary tables tie this method to inherited getFacing slot 20.

The direct calls comprise three fsub, four fmul, three fadd and one native vector normalize. All four external dependencies are pinned by address, size and hash; the three ARM PLT entries also have independently validated GOT/import identities. The selected body contains no GOT operation, string reference, PC literal load or effective dynamic relocation. It uses existing default verification mode without a new context profile.

Pinned WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984` supplies the symbol-matched VehicleCamera method and its partial vector operations. The WCH retail function is 220 bytes; symbol and source reuse do not imply byte identity across games. `wch-source-pins.json` and the proposed database row's `source_reference_files` retain SHA-256 and Git blob identities for VehicleCamera.cpp, Camera.h, CameraVariants.h, Vector3.h, LevelObject.h, Vehicle.h and the per-unit configuration.

The altered Irrlicht crossProduct expression is retained exactly from the pinned reference:

```cpp
return vector3d(-other.Y * Z + other.Z * Y,
                -other.Z * X + Z * other.X,
                Y * -other.X + other.Y * X);
```

Retail retains multiplication by zero and signed negations. Replacing this with a simplified horizontal vector or conventional subtraction would discard observed IEEE signed-zero and NaN behavior. The source retains these ordinary operations without bit casts or forced register values. Its full altered Irrlicht notice remains intact, and the game-body MIT notice is at `src/game/world/WCH-LICENSE.txt`.

The reviewed flags are the established GCC 4.4 O2/PIC baseline plus xscale tuning and no-strict-aliasing, supported by the pinned WCH per-unit configuration and related verified Miami camera methods. Undefined real VehicleCamera::update precedes the selected definition to isolate class metadata ownership. This is an explicit standalone policy, not a claim about original translation-unit order. Complete allocation sizes and whole-program ODR/type equivalence remain unproved; return declarations for uncalled virtual methods are provisional. None earns metadata credit.

All fresh selected/helper memory, full instruction references, vtables and PLT context remain local and ignored under `build/vehicle-camera-facing/`. `candidate-1/proposed-database-row.json` is an integration proposal only; the coordinator registers the production unit and updates progress separately.
