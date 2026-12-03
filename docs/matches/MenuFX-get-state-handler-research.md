# MenuFX::GetStateHandler research

Miami Thumb 0x3b4ca5 is a 202-byte game function, SHA-256 4b7a5ee23a2d4a5ba8ca936ca9a26cc002d6308a2c8e391c9555e7bf0cf4f19c. Fresh Ghidra full bytes at 0x3c4ca4 agree with the ELF, all 98 retained instruction starts and shared live references. The selected symbol contains no GOT, literal, register-call or recursive sites. Thumb calls at +0x78 and +0xaa target the full 8-byte gameswf::free_internal(void*, unsigned int) wrapper. At +0xc4 the full 28-byte MenuFX::GetCurrentState() handles the miss. The default retail helper validator accepts both helper identities. The live callers CanHandleEvent and OnEvent pass the Event's character word and consume the returned State pointer for their own virtual dispatch.

The MenuFX C2 constructor initializes the state array words at +276/+280/+284. The selected function and GetCurrentState use the pointer and signed count at +276/+280. The selected routine scans descending from count minus one, restarting from the original character for each stack entry. Each non-null ancestor visits the State at the current stack index and tests that state's weak character target. The found path reloads the state from the same stack index before returning it. A missing ancestor advances to the next state. The fallback retains the real GetCurrentState call. The source uses an ordinary signed descending index for valid nonnegative stored counts, with no assumed global state-capacity bound.

The State C2 constructor initializes two weak pairs, the first beginning at +72. Its D1 independently uses the proxy at +72. The selected routine consumes that first pair's target at +76. The character C2 constructor initializes its weak parent pair at +60/+64 and calls the actual weak assignment method. An independently captured Miami weak_ptr<character>::check_proxy uses a 32-bit reference count at proxy+0 and a byte at +4. It first checks the stored target for zero. When the target is nonzero and the alive byte is zero, it decrements the proxy word, calls gameswf::free_internal(proxy, 0) exactly at zero, and clears proxy then target. The native selected function inlines this independently on both the state-character and character-parent paths. It does not add a separate null-proxy guard when the target is non-null. The source preserves that existing pair invariant, decrement/store/free/clear order, returned null and traversal timing. Pointer layouts are 32-bit, and unconsumed class declarations remain unknown.

The uniquely matched WCH same-mangled lead is Thumb 0x3f01d1, 142 bytes, SHA-256 00f50d2b900d24f61da92cd1da98f234a29782008bcad2aaf5fd3011041132e8, in menufx.cpp:2160 at Git commit 69988911f45f44aa0abe5305ed57be7161e1d984. It establishes the state-stack and parent search algorithm. Its State header uses a different character accessor representation, while Miami's independent constructor, destructor and selected body establish an in-place weak state accessor. The source does not copy the WCH prefix sizes or its delete spelling for the proxy. Prior RenderFX event-path research suggested the parent layout and expiry pattern, but all consumed weak fields and their accesses are independently recovered on this target and corroborating Miami functions. This is a source lead, without a normalized fingerprint or original source identity claim.

## Bounded compiler pass

The three original compiles used GCC 4.4.0 with the same eleven default flags. Each exited zero and produced one selected Thumb function, with no allocated payload elsewhere or unexpected relocations. Candidates 1 and 2 contain a two-byte ``c046`` NOP outside the selected symbol. Candidate 3 has no exterior padding. All three have two canonical relocation sites for proxy free and one for the same fallback helper, with shifted functions and call sites. Both default validators passed for each original. All compiler stdout streams are empty. Candidates 2 and 3 each retained a 604-byte internally recovered Cygwin fork diagnostic on stderr. No external compiler retries occurred.

| Candidate | Selected bytes | Raw objdiff, both sides | Source variation |
| --- | ---: | ---: | --- |
| 1 | 182 | 49.22449% | Original weak-link accessor with one state guard reused for all ancestors. |
| 2 | 186 | 42.05102% | Explicit pending parent and shared reset. The emitted code still installs the next character before the alive test. |
| 3 | 240 | 37.60204% | Separate first and recurrent state guards with shared reset. GCC kept the cleanup shared but split the live compare and parent-gate blocks. |


Candidate 1 shares a state check between the first and later ancestors, whereas retail emits two checks and rejoins at one comparison. Candidate 1 stores the pending parent in the current register before the liveness test, while retail keeps it separate until that test passes. Candidate 2 retains the same early register overwrite in its object and changes the entry index and character registers. Candidate 3 exposes distinct state guards and preserves one shared reset for each weak link in the object, but GCC split the live comparisons and parent gates and changed the register allocation. The first differences occur at +0x1a, +0x14 and +0x12 for candidates 1, 2 and 3, respectively.

The candidate 3 control-flow model checked 98,304 finite cases with two possible state entries, three possible character records, acyclic parent links, and modeled proxy counts of one or two. This check compares the order of state and parent accesses, comparison, decrement, conditional free, clearing and fallback in that model. It does not establish equivalence for arbitrary corrupted objects, every possible SDK layout, or the compiled instruction sequence.

## Raw comparison and archive

Three GNU reference commands produced and verified all 202 selected retail bytes at each stage. Every entire reference ELF has zero relocation records and sections. Each selected allocation ends with the separately proven two-byte retail alignment NOP outside the symbol. The final reference has only the Thumb mapping at +0. Its SHA-256 is ``7d0aab1f5f55fdb98f131b73e642b1245a8050db0479b7ee9e534484aa0bf761``. Three independent objdiff CLI calls scored the pristine originals. All six raw diagnostic commands exited zero with empty stdout and stderr.

Candidate 1 is the highest-scoring original. Its LF source is preserved byte-for-byte at ``nonmatching/ui/MenuFXGetStateHandler.cpp``, Git blob ``2b607b4aa880dae3974a832e27143f0462f552ca``. The recorded original GCC argv compiled the same raw source bytes at ``src/game/ui/MenuFXGetStateHandler.cpp``. The exact source and original receipts for all three candidates remain intact.

| Candidate | Compiled source SHA-256 | Whole original ELF SHA-256 | Raw report SHA-256 |
| --- | --- | --- | --- |
| 1 | ``c7b31376272c6f450ed39caf2d56b9627923be33d479030ec961ed4ac758a5a8`` | ``8093fba12e2303c4e7e302ff0f678e7ab574a7660abbb9b0a824919ded6e05df`` | ``4ff54eabb8d52ac7ac4397bd2d6b4c1389163081e4f1ce982b36328da3356b3c`` |
| 2 | ``f47acc2ea86d3c2f962836cdccac804d4efa5f6d958685c2ead7a8b1aed00bed`` | ``e0f8d57a3e2e7f2e9bf2ac53f8cb85a10521e29e6801b40d62aa23c3beb44dfd`` | ``caa668b1f0bfbb0cfa2fd308e2e86aa03efd785cb7590ddb68a3d3b724b2cd3e`` |
| 3 | ``b713a947c9cf84e75aa17ae9fd86975811a7a52a1faec3f13012db60a24ff61d`` | ``cf9b2249c4373f0861d13adf24018c9daf3d4ce0638f2a375b5086c07858f062`` | ``c7504068101ec7a40e5859c5f2a3dd5519b42409c1b88ed17d17ab557b8eaf42`` |


From the repository root, compile the archived copy with the pinned legacy ARM GCC 4.4.0 executable at ``ARM_EABI_GCC`` and the matching runtime DLLs on ``PATH``. This reproduces an original object diagnostic from the archive path.

```sh
mkdir -p build/menufx-get-state-handler-repro
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing \
  -c nonmatching/ui/MenuFXGetStateHandler.cpp \
  -o build/menufx-get-state-handler-repro/menufx-get-state-handler.o
```

No candidate underwent linked, production, or full byte-match validation. This inactive research unit earns zero game, data, dependency, and completion credit.

## WCH Git provenance

All entries are pinned to ``69988911f45f44aa0abe5305ed57be7161e1d984``.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| ``config/functions.tsv`` | ``914b980d90c56e53668dc27190ba6476e1e9a932`` | ``47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`` |
| ``config/matches/renderfx-animation.json`` | ``0b221087763b7a581ab2cf2c8cf84a11b0d3064e`` | ``b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde`` |
| ``src/game/rendering/menufx.cpp`` | ``d325dd177a4493333c4cd7456ff1dc316652ac80`` | ``c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f`` |
| ``src/game/rendering/RenderFX.h`` | ``c42af178c0bed5eb05f1aa6d70487c07d062098b`` | ``95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba`` |
| ``src/game/ui/MenuState.h`` | ``ff6fb003edf8d32e13a4f5c14898bc85f9fbcf38`` | ``e46ff8e0da1daaf76f45fa1537df35c4b041911c2bc32aca3b9c06ef9c52e7a0`` |
