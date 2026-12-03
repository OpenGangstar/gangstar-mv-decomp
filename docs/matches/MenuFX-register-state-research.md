# MenuFX::RegisterState research

Worker ownership is isolated to worker_3_sol. Miami Thumb 0x3b4fc9 is a 128-byte game function, SHA-256 8c06d84a665d2c0beb0a50bf18e98facccf90d9c864c0087a4d3190b5f3da3b8. Fresh Ghidra full bytes at 0x3c4fc8 agree with the pinned ELF and all 61 retained instruction starts. The selected body has no literals, GOT context, dynamic relocations or recursion. Ghidra identifies 24 direct calls within FUN_00367018. That live graph is a slice of a complete independently authenticated 2,920-byte ELF MenuManager::setup() at Thumb 0x356dd1. Each call record has a verified live instruction anchor and the full caller memory agrees with the ELF. No Ghidra boundary or symbol definition was changed.

Three true native Thumb calls are RenderFX::Find(const char*) at selected +0x48, gameswf::weak_ptr<character>::operator=(character*) at +0x54, and gameswf::array<MenuFX::State*>::reserve(int) at +0x7a. All full helper pins pass the existing default retail validator. The one register dispatch at +0x64 reads the State primary vtable and invokes slot +8 with the State receiver. The primary vtable address points for MenuFX::State and MenuState start at table +8 with zero offset-to-top. Each verified live slot is R_ARM_RELATIVE and resolves to the respective native Create entry. The return from the weak assignment is discarded in this caller, so the candidate's return declaration describes only the consumed call.

The selected function first sets the State owner pointer at State+4 to the incoming MenuFX receiver. The MenuFX base constructor and independent RenderFX C2 corroborate the primary base at zero and derived secondary vptr at +256. The registered state array starts at MenuFX+260 and uses signed size/capacity at +264/+268 and pointer elements at +260. The real reserve body checks its byte at array+12 and manages capacity/heap storage. RegisterState computes old size plus one, tests new size nonzero and greater than capacity, and reserves new size plus half. It uses the pre-reserve index. The append initializes that slot to zero, reloads the array base, records new size, then writes the State pointer to the same slot. The sequence is kept at source, with no claim that the optimizer will preserve the same instruction layout. Valid existing storage and representable size growth are assumed.

A null name parameter selects the State's name bytes beginning at +8. State C2 copies its given name to +8 and constructs the first weak pair at +72/+76. WCH declares the 64-byte name occupying that observed interval. The native Find helper returns a character used immediately by the actual weak assignment at State+72. The 88-byte assignment proves a target store into the second weak word, acquisition of the target's actual proxy, release of the old proxy and increment of the new proxy when necessary. The selected caller simply invokes that native method. It then stores zero to character+171 and dispatches Create. No extra null guard intervenes between finding, assigning, hiding or creation. The candidate preserves the observed valid-character assumption and makes no claims about full SDK declarations.

The unique same-mangled matched WCH lead is Thumb 0x3edfb9, 104 bytes, SHA-256 ed97ea58d99fd7b1cd93ea753dfce759baac1a7da49d67138fb1b1ddcc46d5d4, in menufx.cpp:567 and pinned commit 69988911f45f44aa0abe5305ed57be7161e1d984. It supplies the registration and default-name algorithm. Miami independently supplies inline append ordering, field offsets, weak assignment identity and visibility byte access. Prior MenuFX Update and GetStateHandler were reuse leads only; the relevant components have fresh corroborating captures.


## Original objects and raw comparison

Two original GCC 4.4.0 invocations used the same eleven default flags. Both exited zero. C1 had empty streams. C2 had empty stdout and 1,812 bytes of internal Cygwin child-fork diagnostics in stderr. The one C2 GCC invocation still produced the same whole 1,304-byte ELF as C1. There was no external retry.

C2 placed the same measured append operations into an ordinary inline member following the pinned WCH ``append(&state, 1)`` call. The sole one-element instantiation preserves reserve requirements, pre-reserve index, zero initialization, base reload, size publication, and final pointer store. Both originals have the same 128 selected Thumb bytes, exact canonical Thumb call relocations at the three native direct-call sites, the same register call at +0x64, and a single allocated function with no exterior bytes. Eight of the 116 nonrelocated bytes differ from retail, all within the append at +0x2a..+0x3e. The retail indexing offset is in r1, the first array base is in r2, the reloaded base is in r3, and the size offset is in r2. GCC uses r2 for the indexing offset, r1 for the two array loads, and r3 for the size offset. The load and store order is identical. The source hypothesis did not change register allocation, and this pass ended after two candidates.

Three GNU commands produced an independent full 128-byte retail reference with verified selected bytes, zero relocation records and sections in every stage, and one final Thumb mapping at +0. The reference SHA-256 is ``8bb5fe9206f08da3d461c03e682c7345735ef781fa470a49cb21d4039ec01bce``. One actual objdiff invocation compared C1 and measured **98.934425% on the left and 98.934425% on the right**. The same score applies to the byte-identical C2 object without a second CLI execution. All four raw diagnostic commands exited zero with empty streams.

The C1 source is archived at ``nonmatching/ui/MenuFXRegisterState.cpp`` (Git blob ``c4d044d891723e8dd6f522a4f4bcea011e801a94``). The actual compiler input was ``src/game/ui/MenuFXRegisterState.cpp`` and used the same LF bytes. C2 used the separate source path listed in the experiment history. Both source files, pristine original objects, streams, and command receipts remain preserved.

| Artifact | SHA-256 |
| --- | --- |
| Candidate 1 original LF source | ``9a6f732a65e7f8e3754d279ecf74fc33c26ed7ce4bb06d525530c1e58475d102`` |
| Candidate 2 original LF source | ``017397e3647574174bc96fb3fa347135ad90b4f538ed457ba239912ff70a8e59`` |
| Both original ELF containers | ``f17bb90d6d105ba8970ad170149c500137d13c7545bb1f230472ae736765683b`` |
| Both original selected Thumb extents | ``f036075e9837040dcad1d33f1ecb285206a96b29b4d8fa2e68286c2c1d9e322d`` |
| Actual C1 raw objdiff report | ``871a1042cc9b69dbded1def4170f9b08f7cc371a145a72cd04de53c237a73157`` |

To compile the archived source from the repository root, set ``ARM_EABI_GCC`` to the pinned legacy ARM GCC 4.4.0 executable and make its runtime DLLs available on ``PATH``.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/ui/MenuFXRegisterState.cpp -o build/menufx-register-state.o
```

Linked and production validation were unattempted. The inactive archive contributes zero game, data, dependency, and complete-unit credit.

## WCH Git provenance

All entries are from ``69988911f45f44aa0abe5305ed57be7161e1d984``.

The frozen MCP capture's wch.address field contains a Miami caller-row address (0x00367806). The frozen WCH ELF pin and unique matched WCH config/functions.tsv row independently identify the actual WCH entry as Thumb 0x3edfb9 (104 bytes).

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| ``config/functions.tsv`` | ``914b980d90c56e53668dc27190ba6476e1e9a932`` | ``47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`` |
| ``config/matches/renderfx-animation.json`` | ``0b221087763b7a581ab2cf2c8cf84a11b0d3064e`` | ``b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde`` |
| ``src/game/rendering/menufx.cpp`` | ``d325dd177a4493333c4cd7456ff1dc316652ac80`` | ``c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f`` |
| ``src/game/rendering/RenderFX.h`` | ``c42af178c0bed5eb05f1aa6d70487c07d062098b`` | ``95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba`` |
| ``src/game/rendering/CharacterVisibility.h`` | ``8275b13771bad9242a693d2e853a8357220639e8`` | ``1c43272a6cf348221338ba4af768b2154bd4b14756ff0e1f36a183164340b88f`` |
| ``src/game/ui/MenuState.h`` | ``ff6fb003edf8d32e13a4f5c14898bc85f9fbcf38`` | ``e46ff8e0da1daaf76f45fa1537df35c4b041911c2bc32aca3b9c06ef9c52e7a0`` |
