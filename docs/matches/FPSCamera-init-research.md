# FPSCamera initialization research

The selected Miami function is `_ZN9FPSCamera4initEP11LevelObjecti`, Thumb `0x3533a1`, 236 bytes. Its complete span has 226 instruction bytes, a natural two-byte `c046` alignment instruction, and two four-byte literals: owner-relative offset 1612 and float 300.0. Fresh actual MCP memory agrees with the pinned ELF. The target has eleven direct calls and six virtual calls; default verification is feasible without GOT, local-string, switch-table, or imported-global caller support.

The pinned WCH `FPSCamera.cpp` implementation is a matched 212-byte counterpart, but Miami changed the algorithm. WCH derives eye position from a scene transformation and 75-unit up-vector offset. Miami calls native `Camera::init(object,0)`, reads owner position, replaces its Z with the weapon's position Z, and chooses either an observed pointer's position plus integer targeting offset or owner front times 300 plus that origin. Native setters run in position/look-at order. Byte32 clears even when owner is null. No null-weapon guard occurs in the retail function.

Fresh actual Character vtable slot 316 resolves to `Character::getWeapon() const`, not a partner getter. Slots 92 and 104 are hidden 12-byte `GetPosition` and `GetFront` results. The second GetPosition is invoked on the returned weapon. Character getWeapon loads pointer offset 1712; Character getVehicle loads 1368, so the separately consumed 1612 pointer is explicitly unnamed in source. Its virtual 92 returns a 12-byte position and virtual 60 returns an integer targeting offset; the actual LevelObject/Vehicle/Character targeting getters return integer 0/100/100. This consumed declaration corrects the provisional unconsumed vector return in earlier isolated views. No complete Character size or1612 ownership/type identity is asserted.

`src/game/core/FPSCameraInit.cpp` contains standalone partial interfaces and ordinary C++. Its actual undefined update declaration precedes selected init to isolate class metadata ownership; original TU ordering is unknown. These declarations must not be combined with incompatible partial views. All called virtual slots are grounded in the fresh tables; uncalled prototypes are provisional. The owner is viewed through the consumed Character interface and the observed1612 pointer through its consumed LevelObject prefix, without synthesizing class instances or absolute function-pointer calls.

`build/fps-camera-init/proposed-unit.json` is inactive. Six full helper bindings are independently checked by current production retail binding validation: native Camera init96, setPosition14, setLookAt14, and ARM PLT i2f/fadd/fmul12 each with exact GOT/import identity. Their full pins are in retail-proof.json. The first unchanged candidate emits exactly eleven canonical direct-call relocations validated by current strict default verification. Its sole nonempty allocated section and sole sized definition are the 236-byte selected function; no class metadata or extra payload is emitted. The original raw symbol differs at unresolved call sites; strict ordinary normal-address linking reproduces every retail byte. Real objdiff reports 95.28571% for the raw object and 100% for the normal linked function. The unit remains inactive and uncredited until coordinator integration.

The first bounded hypothesis uses ordinary vector multiply-plus and the established GCC 4.4 ARMv5TE Thumb PIC flags, xscale tuning and no strict aliasing. WCH's per-unit settings are preserved in the source-pin ledger: its GCC 4.2.1/EABI 4 flags provide provenance, not an instruction to transplant toolchain ABI flags. Any later candidate requires actual original-object evidence and a fresh coordinator compiler grant. Complete original sections/definitions/relocations and metadata will be inspected before strict normal-address comparison when the symbol size fits.

Game-body leads retain the WCH license path `src/game/world/WCH-LICENSE.txt`. Altered Irrlicht vector declarations retain the full notice in the source. Reference SHA/blob pins, target bytes, fresh instruction references, related getter/constructor memory and vtables are in `build/fps-camera-init`. All nine tool commands terminated successfully without retries or stderr. Original object SHA256 is 830b85bbd612e802205435fed5e1f2a05d12524a5905299cfdb9d932cad90e32; normal ELF SHA256 is 219fbb476257f27af29e1b5f51c3a9fc2750c00011e2dca3bf9464643891470b. Full original sections, definitions, mapping symbols, eleven relocation roles, command/tool/source pins, raw/linked comparisons and real diagnostic reports are retained in candidate-1. Source SHA256 remains ed05c580c58726b0abb338379f98535f9482e222b67f1c3cf18d990865dad9ec. Compiler gate was released immediately after all tool processes terminated.


## Coordinator production integration

Fresh coordinator Ghidra MCP memory for all 236 bytes equals the pinned retail
extent. Independent review of the original object, all six native/PLT helper
pins, canonical calls, sole allocated section and sole public definition passed.
The coordinator then independently compiled and normally linked the registered
source with retail input and repeated the production verifier without retail
input. Both reproduced original object SHA-256
`830b85bbd612e802205435fed5e1f2a05d12524a5905299cfdb9d932cad90e32`
and normal ELF SHA-256
`219fbb476257f27af29e1b5f51c3a9fc2750c00011e2dca3bf9464643891470b`.
The complete selected 236-byte extent matches retail. The active unit is
`fps-camera-init`; full recording, repository, clean-clone and publication gates
remain pending. Native Camera::init remains a pinned dependency and receives no
extra credit through this unit.


## Complete coordinator local gates

Full 99-unit retail recording and the subsequent full retail rebuild passed.
All 459 required tests, repository checks and generated-progress checks passed.
The report records 161 of 8,045 game functions and 12,908 of 918,742 code bytes
(1.40%), with zero matched data and zero complete units. All 228 report units
retain all 8,045 actual function entries. The previous 97 unit records, 173
database rows and seven context records are preserved. Independent staged
review passed; source/context Git blobs equal verified bytes and no assembly
or binary payloads are staged. Clean-clone and CI publication gates follow.
