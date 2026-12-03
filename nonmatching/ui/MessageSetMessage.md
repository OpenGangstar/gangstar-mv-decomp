# Message::setMessage research

Miami Thumb export 0x2bb435 covers 108 bytes and 47 instructions. Fresh Ghidra at 0x2cb434 agrees with the complete pinned retail ELF and every modeled row. The preceding clearMessage ends at its entry and MissionObjective::setMessage begins at the next address, 0x2bb4a0 even. There is one selected Thumb mapping and no literals, padding gap, computed dispatch, direct global load or in-symbol relocation.

Ghidra reports 12 direct calls and the external entry xref. Each call instruction and adjacent memory are captured. Retail ELF joins the sites to GS3DStuff::update (2), MissionObjective::setMessage (1), SideMission::stop (1), SideMission::update (4), Mission::update (1), Mission::end (1) and Mission::start (2). The full seven underlying retail function ranges agree with loaded memory. One GS3DStuff site is attributed to a synthetic Ghidra fragment and one has no Ghidra owner. Both are direct calls inside the verified GS3DStuff ELF extent. The caller decode records call-site operand preparation and successors. Observed immediate slot words include 9, 11 and 12. There is no demonstrated use of a selected return value, and the matched WCH declaration is void. No complete Miami enum or language-level return declaration is proven.

## Layout and helper ABI

The two Message constructors agree over their complete 140-byte retail ranges and write animation pointer +88, primary message animation +92, fallback +96, text slot word +100, timer +104, animation ID +108 and current text ID +112. They initialize the byte flags at +148,+149,+150. The character-string overload uses the storage after +112 and readback confirms the adjacent timer and flag behavior. setTimer and clearMessage independently corroborate the state offsets. The source uses a partial 32-bit-prefix view with no instantiation or hierarchy claim. The constructor's vtable GOT relation and the loaded 124-byte table were joined separately, including the three address points. None of these vtable words is used directly by the selected member.

| Offset | Real Thumb callee | Observed ABI role |
| --- | --- | --- |
| +0x0a | MenuManager::getInstance, 0x355edd/84 | No arguments, returns pointer to guarded local singleton. Its guard and BSS extent were verified. |
| +0x16 | MenuManager::setText(eText,int,int*), 0x355275/96 | r0 singleton, r1 old slot, r2 -1 and r3 null. Native helper accepts an unsigned slot 0–22 on the ordinary path and has a -1 clearing path. It emits 0/1 in r0 and the selected member discards that word. The call declaration retains the existing effect-only WCH/RaceReset view. |
| +0x32, +0x4e | Message::setTimer(int), 0x2bb3d1/22 | Receiver and duration word. Duration -1 sets the +149 byte and otherwise writes the timer and clears that byte. |
| +0x3c | Message::clearMessage(bool), 0x2bb415/30 | Receiver and false. The false edge uses +96 fallback animation and clears timed display at +148. |
| +0x5e, +0x66 | Message::setAnim(int), 0x2bb405/14 | Receiver and animation word, either +92 value or re-read current ID -1. Stores the ID at +108 and dispatches the related AnimObject with its third ABI word zero. |

All five complete genuine native Thumb bindings were authenticated by live and retail bytes and the standard relocation-free binding parser. The helper-only singleton and vtable references remain outside selected code and progress credit.

## Selected operation

The function gets the MenuManager and clears the previous text slot before testing Message state. The timed path requires a set timed-display byte, new ID different from -1 and new ID different from stored ID. That path stores the ID, calls setTimer, stores the new slot, calls clearMessage(false), sets the pending byte to one and returns. The other path stores the ID, calls setTimer, stores the slot and chooses between the current animation setting and -1 by re-reading the current ID after setTimer. C1 uses ordinary conditionals and calls and retains that post-call read.

The same mangled WCH function is marked matched at 0x329189 for 90 bytes. The source lead is Message.cpp, with pinned Message.h, MenuManager.h and HudElement.h. Miami's initial clearing call and the extra -1 gate are established independently. The WCH enum carries a full-width anchor, and the Miami physical representation and observed slot values are corroborated above. The C1 declaration gives its own names to observed slot words and uses the WCH width anchor. The original complete enumerator set and member names are unproven. Live WCH MCP is unavailable; evidence uses immutable Git blobs and the pinned WCH ELF. The full WCH MIT notice is retained.

## Bounded compiler history

The four compiler probes are complete, and no further probe is planned.
C4 preserves the original C1 if/else source and the C3 flags. It restores
all seven retail call positions and retains a byte-identical ELF to C3.
Five nonrelocated bytes remain at +0x46, +0x62–0x63, and +0x6a–0x6b. C3 and C4 tie at 86.59574% on both
raw objdiff sides, and C1 and C2 score 35.0% on both sides. The independently
assembled reference is all 108 selected retail bytes with a Thumb mapping at
zero, no exterior padding, and no relocations anywhere in its ELF. C4 uses
the original if/else source while preserving the later compiler result.

| Candidate | Change | Selected bytes | Raw objdiff |
| --- | --- | ---: | --- |
| C1 | WCH-aligned if/else with the Miami initial clear and extra ID guard | 108 | 35.0% / 35.0% |
| C2 | Explicit timed early return, same flags | 108 | 35.0% / 35.0% |
| C3 | C2 source with only the per-unit block reordering flag added | 108 | 86.59574% / 86.59574% |
| C4 | Original C1 source under unchanged C3 flags | 108 | 86.59574% / 86.59574% |

Without the flag, both sources place the ordinary block before the timed
one. With the flag, both place the two bodies and all seven calls at
retail offsets. The retail timed path branches to the shared pop at +0x62.
The non--1 ordinary path falls into that pop, and the -1 animation path
branches back to it. The C3/C4 shared pop is +0x6a, reached by the timed and
ordinary non--1 branches while the -1 branch falls through. The residual
is therefore a shared epilogue placement difference.

GCC 4.4.0 documents block reordering as enabled at -O2. Appending
`-fno-reorder-blocks` isolated its effect in these actual probes. The
original shipping flags, source control-flow spelling and complete types
remain unestablished. [GCC 4.4.0 optimization options](https://gcc.gnu.org/onlinedocs/gcc-4.4.0/gcc/Optimize-Options.html).

| Candidate | Compiled source SHA-256 | Original ELF SHA-256 | Selected SHA-256 |
| --- | --- | --- | --- |
| C1 | `58d3bdba146b4f47a75cf6c9e2c85bdac035cbe08633075653cd0361e21f60bf` | `986d8afa1c3e54678361940fa0050d34a779e3424f5532355e5395d30dca5af6` | `00a639c49ac11ffe0a6cf33a1249d47ede0f384720ef76f3d6d74eb362302471` |
| C2 | `5990d1eab88f803fe7b332f3e18a27942c8ba5b1832cd13bf87b62b164eb34bf` | `986d8afa1c3e54678361940fa0050d34a779e3424f5532355e5395d30dca5af6` | `00a639c49ac11ffe0a6cf33a1249d47ede0f384720ef76f3d6d74eb362302471` |
| C3 | `5990d1eab88f803fe7b332f3e18a27942c8ba5b1832cd13bf87b62b164eb34bf` | `83924df979367c6eedf04827a310b34f3d8ce3b09a3a414620a26b9ec61e9889` | `c1642de58346300276696f609fc4781a31c6bbe09d9df934b9e71301cbc12640` |
| C4 | `58d3bdba146b4f47a75cf6c9e2c85bdac035cbe08633075653cd0361e21f60bf` | `83924df979367c6eedf04827a310b34f3d8ce3b09a3a414620a26b9ec61e9889` | `c1642de58346300276696f609fc4781a31c6bbe09d9df934b9e71301cbc12640` |

All four GCC invocations exited zero with original objects intact. C1 and
C3 streams were empty. C2 and C4 retained 1,815 and 604 stderr bytes from
internal Cygwin fork recovery. No external compiler retries were issued.

The archive can be compiled outside the active build using the pinned
GCC 4.4.0 toolchain on PATH:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-reorder-blocks -c nonmatching/ui/MessageSetMessage.cpp -o build/message-set-message.o
```

This archive remains inactive, with no linked or production match and zero
function, code, dependency, data or complete-unit credit. The adaptation
retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).
