# MenuFX::Update research

Worker ownership is isolated to worker_3_sol. The target is unclaimed in published main 953bf291bd531f75d4072bbeb8464e450a37bcbe, with 125 verification units and 214 database rows. Miami Thumb 0x3b4af5 has 432 selected bytes, SHA-256 615da72e75507cc8b7c2201e4b0d5a10850c737c83017096bbea5308b0ebb02f. Fresh live memory at 0x3c4af4, the Ghidra function graph, and all 211 retained starts agree with the pinned ELF. No selected GOT, literal, dynamic relocation or recursive path is present. There are five direct Thumb calls and three register calls. Both MenuFX and MyMenuFX primary address points at vtable+8 expose Update at +16 with zero offset-to-top. The live pointer words match the ELF with R_ARM_RELATIVE adjustment. The entry has no distinct direct caller in Ghidra.

Incoming r0 is the MenuFX receiver and r1/r2 carry elapsed/render to RenderFX::Update at +0x16. The qualified call uses the same primary receiver address. The RenderFX base constructor uses a 256-byte prefix, with the four Controller records beginning at +88 at 40-byte stride and trailing words at +248/+252. The MenuFX constructor installs a second address point at +256, independently initializes registered state array fields +260/+264/+268 and stack fields +276/+280/+284. Only consumed pointers and counts are reconstructed.

With signed positive stack size, the last State receives Update(elapsed) by primary slot +32. It can change the stack; the target reads the stack count again on this path. The routine scans downward from size minus two. For each other stack State it resolves the first character and reads the byte at character+171. Visible backgrounds dispatch UpdateBackground(elapsed) through State primary slot +40, reloading the State pointer before the call. Both the base State and MenuState primary address points have these independently observed slots, with their respective concrete Update entries. State+72/+76 are the first weak pair. Its other weak pair is not used here. Its status is a word at +88.

After the background pass, the target walks the registered states upward, rereading their signed count. A state with status 2 uses its first character in a primary slot +152 play-state query. The captured character and sprite vtables resolve this to the corresponding native get_play_state() const. Only result 1 continues. The target reloads the state and resolves its first character again for the visibility comparison. It reads the four controller words at +116/+156/+196/+236 only after a visible character passes that check. They are the fourth character slots (+28) within the measured Controller records, and Controller::Reset supplies corroborating smart-pointer stores. This routine only consumes their raw target words and short-circuits on the first non-null word. There is no controller proxy or extra liveness test. When all four are empty, a fresh weak resolution on a freshly loaded state precedes the byte-zero store to character+171.

Each weak resolution tests the stored target before reading the proxy alive byte at +4. Three native paths implement the same inline expiry sequence: decrement and store the proxy's signed word at +0, call gameswf::free_internal(proxy, 0) if the result is zero, then clear proxy and target. The intermediate registered-state visibility check instead calls the real smart_ptr_proxy::operator=(weak_proxy*) with a null argument, then clears target. This routine's complete body decrements the previous proxy and can free it, then stores the new pointer. Its return is discarded by this caller and remains provisional in the standalone declaration. The update body dereferences the resolved characters without inserting new null guards. The source preserves those observed caller-state assumptions and does not claim a complete SDK layout.

The matched WCH same-mangled method is Thumb 0x3f0139/150, SHA-256 61c46fb67641330e9341cad8c52cd3f2f7dc70dfc9cc05f4d59e9d7a73471583, at menufx.cpp:721 and pinned commit 69988911f45f44aa0abe5305ed57be7161e1d984. Its source gives the base update and registered-state flow, while the additional reverse background loop, weak lifetime split, exact state/Controller offsets and Miami primary dispatch are grounded independently in fresh Miami captures. Existing MenuFX GetStateHandler and CollectCharacters research only corroborates offsets already independently observed here.

## Original objects and raw comparison

Two original compiler invocations used GCC 4.4.0 with the same eleven default flags. Both exited zero with empty stdout and stderr. The source change expressed the final hide condition positively while preserving visibility, ordered controller tests, weak operations and the incremental count reread. The two distinct LF sources produced byte-identical 1,560-byte ELF files. Each has one allocated 424-byte Thumb function, with no exterior alignment bytes or other allocated payload. The default object and retail-helper validators passed for both. No external compiler retry occurred.

The first differing non-call byte is at +0x0d, where GCC chooses a different register for the stack count offset. The base call and top-State dispatch remain at their retail sites. All five direct calls and all three register dispatch roles are present. The emitted weak paths keep the same lifetimes and access widths, but the cleanup blocks and later call sites differ. Both originals branch from the final hide store to a shared loop increment; retail has a distinct signed-count reload and increment after successful hide. The C2 source condition did not alter the object, and no further distinct ABI or lifetime hypothesis was established.

Three GNU commands produced an independent full 432-byte retail reference, with exact selected bytes and zero relocation records and sections in all stages. The final reference has only its Thumb mapping at +0 and no exterior padding. Its SHA-256 is ``d38a40415e63959ac076e56b111bce759b6b93f823502b36414ef7eda0b3f8c7``. One actual objdiff invocation compared candidate 1 and measured **64.061615% on both sides**. Candidate 2 has the same whole original ELF and inherits that result without a second CLI run. All four raw diagnostic commands exited zero with eight empty streams.

The earlier exact LF candidate is archived at ``nonmatching/ui/MenuFXUpdate.cpp``, Git blob ``8b71c3737c5a1753951b7360651634de1947aad4``. The original compiler argv used ``src/game/ui/MenuFXUpdate.cpp`` and those exact raw bytes. Both original source paths, streams, objects, and receipts remain preserved.

| Evidence | SHA-256 |
| --- | --- |
| Candidate 1 original LF source | ``e9a60656220a5a0005d8fa8cd037ff014816bc3b1d27de0f9033558ccb5ac8aa`` |
| Candidate 2 original LF source | ``ecc53e33e74b58c42be1c858e3653cbec76acb7d726e89ee6157b74023dde1f4`` |
| Both whole original ELF containers | ``0cf7b34e1b235a60e6d8fcfb7ef0f05c2f1dc71f57e88f840719a1dd63811a11`` |
| Both selected original functions | ``d66e8cf55f15fb529888b7e5327f7515f3703f7c2f8c03cee906fabe6a96007e`` |
| Actual C1 raw objdiff report | ``fa4747c4e1a644ea9940d509c28617d2b7d34d2bb760a379de29aaf4d8a9cb05`` |

To compile the archived source from the repository root, set ``ARM_EABI_GCC`` to the pinned legacy ARM GCC 4.4.0 executable and make its runtime DLLs available on ``PATH``.

```sh
mkdir -p build/menufx-update-repro
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing \
  -c nonmatching/ui/MenuFXUpdate.cpp \
  -o build/menufx-update-repro/menufx-update.o
```

The original diagnostic is raw only. Linked and production validation remain unattempted, and the inactive archive contributes zero game, data, dependency, and complete-unit credit.

## WCH Git provenance

All entries are from ``69988911f45f44aa0abe5305ed57be7161e1d984``.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| ``config/functions.tsv`` | ``914b980d90c56e53668dc27190ba6476e1e9a932`` | ``47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`` |
| ``config/matches/renderfx-animation.json`` | ``0b221087763b7a581ab2cf2c8cf84a11b0d3064e`` | ``b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde`` |
| ``src/game/rendering/menufx.cpp`` | ``d325dd177a4493333c4cd7456ff1dc316652ac80`` | ``c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f`` |
| ``src/game/rendering/RenderFX.h`` | ``c42af178c0bed5eb05f1aa6d70487c07d062098b`` | ``95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba`` |
| ``src/game/rendering/CharacterVisibility.h`` | ``8275b13771bad9242a693d2e853a8357220639e8`` | ``1c43272a6cf348221338ba4af768b2154bd4b14756ff0e1f36a183164340b88f`` |
| ``src/game/ui/MenuState.h`` | ``ff6fb003edf8d32e13a4f5c14898bc85f9fbcf38`` | ``e46ff8e0da1daaf76f45fa1537df35c4b041911c2bc32aca3b9c06ef9c52e7a0`` |
