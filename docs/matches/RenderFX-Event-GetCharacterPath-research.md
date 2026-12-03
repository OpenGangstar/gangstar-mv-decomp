# RenderFX::Event::GetCharacterPath research

Miami Thumb symbol `_ZN8RenderFX5Event16GetCharacterPathEv` at `0x35bfc1`
contains 202 code bytes. Live Ghidra memory, 98 instruction starts, three
direct calls and five incoming call sites agree with the pinned retail
ELF and retained listing. There are no target literals, GOT loads, or
indirect calls. The direct helper is native Thumb `gameswf::free_internal`;
`strcat` and `strlen` use their verified ARM PLT entries.

The matched 192-byte WCH counterpart at `0x2e76e9` supplies the path
algorithm from `src/game/ui/MenuState.cpp` at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. `RenderFX.h` and
`RetailSwfString.h` supply the cache and tag-first string accessor.
Miami's field offsets and native weak-reference release are independently
corroborated by the Miami constructors, event producers, and
`gameswf::weak_ptr<gameswf::character>::check_proxy`.

The method returns the cache pointer at Event+37. Miami's observed
stack-backed event allocations are compatible with the WCH 256-byte
cache at that offset. The target reserves 128 bytes for 32 name pointers.
The reconstruction preserves the native assumptions about path length and
parent depth. Exact field definitions outside the consumed prefixes and
maximum lengths for every Event remain unverified.

| Source probe | Selected bytes | Differing comparison bytes | Raw objdiff |
| --- | ---: | ---: | ---: |
| WCH-style indexed join, adapted for Miami | 218 | 212 | 45.010204% |
| Reverse cursor with explicit final-name exit | 216 | 211 | 43.214287% |
| Early alias of the cache pointer | 214 | 205 | 44.561226% |

All probes used the same eleven established GNU ARM flags. All three
objects retain the three native helper identities but emit four call sites
because GCC duplicates the loop's `strcat`. The compiler also retains the
Event pointer through separator writes, saves r8 and sl, and reserves
132 local stack bytes. Retail shares one concatenation site, reuses the
Event register during the separator loop and reserves 128 local bytes.

Raw objdiff compared each original compiler ELF with one independent and
byte-exact 202-byte Thumb retail reference. The first probe has the
highest raw score and is preserved under `nonmatching/rendering`.
The three source probes close this pass with zero matching credit.

The byte-difference counts mask only common canonical call words at matching
offsets. Because these call layouts differ, the counts include unmatched
relocation positions and bytes beyond the shorter retail extent. They do not
measure an isolated instruction mismatch rate. The gameswf helper and runtime
imports are excluded from game matching credit.

To recompile the archived first source with GCC 4.4.0:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/rendering/RenderFXEventGetCharacterPath.cpp -o build/renderfx-event-character-path-research.o
```

This command produces an unresolved object. The archive has no active unit;
complete original-address linked verification remains absent.

The archived C++ intentionally retains its exact verified LF compiler input, including one blank line at EOF. Its recorded source hash and Git blob include that line.
