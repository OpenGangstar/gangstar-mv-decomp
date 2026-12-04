# Mission::idle

The Miami Thumb function _ZN7Mission4idleEv is at 0x2e4ea1 and its
100-byte ELF extent is [0x2e4ea0, 0x2e4f04). The complete retail span
hashes to c30d29f46f77418a31fedae06acc963f05547ed0bce4605bdb2f727020312cdc.
Fresh Ghidra MCP and independent ELF/Capstone inspection established four
direct callers, eight direct Thumb calls and the full code/data mapping.

The C2 source is based on the matched 76-byte WCH Mission::idle at
0x3365a5. The WCH source is Mission.cpp lines 208–219 at
69988911f45f44aa0abe5305ed57be7161e1d984, Git blob
8e6d5848052d2f665bc728bd8a9c4829fbfa9446. The WCH contributions use the
license retained at src/game/rendering/WCH-LICENSE.txt. Miami resets
text slots 11 then 10, and clears two HUD Message objects at offsets
204 then 196 through CHudManager::s_hudManager. WCH uses different menu
slots and one message through the Application HUD. The Mission class
prefix, HUD fields, and enum representation are limited to this experiment.

## Compiler results

Two isolated GCC 4.4.0 compiler invocations each returned 0 and
produced a 100-byte Thumb extent. C2 retained the same source and added
only -mtune=xscale. Both original GCC objects have eight R_ARM_THM_CALL
relocations with signed addend -4, GOTPC25 with addend 28 at +92 and
GOT26 with addend zero at +96. The padding at +90 is c046. The two pool
words in the original compiler objects are 1c00000000000000. The
retail values a8ec3800a4340000 resolve to the real HUD pointer-storage
GOT slot at 0x67702c, with writable NOBITS at 0xaa4fe4.

C2 corrected offsets +62 through +65. Offsets +4 through +7 still differ.
GCC places movs r7,#0 before rsbs r5,r5,#0, and retail places the rsbs
first. The field stores and all call sites agree. The read-only
comparison finds 56 of 60 nonrelocated bytes equal. That count measures
byte agreement outside the relocation words. It is not an objdiff score.

| Candidate | Original object SHA-256 | Different bytes outside relocation words |
| --- | --- | --- |
| C1 | 529eacb0529fbbeade3d45ea3d211857445db112e34b8169a6c9857f775323a4 | +4–7 and +62–65 |
| C2 | dbe279fd114914c28d2f2f210f45cb75f2b035e4c8caade754a8bd4c3e858414 | +4–7 |

The original compiler streams and transient internal Cygwin diagnostics
remain in the research directory. The archived C2 source normalizes
one final CRLF to LF for the repository's text rules. The original raw
compiler input remains unchanged and hashes to
aa5b4d2edd4c23f092ab574d583704ed8ef35052c3b8e257d9d168f5118a6a48.

## Raw objdiff

Three successful GNU reference-only commands generated the complete
100-byte retail reference with an EABI4 header. The initial wrapper
expected EABI5 for this reference and stopped before any CLI attempt.
An independently audited continuation reused the original EABI4
reference and both untouched EABI5 compiler objects.

Objdiff 3.8.1 was invoked once against each original compiler object.
Each CLI process exited 1 with Unsupported ARM implicit relocation 25
while loading its original object. Both stdout files are empty and
neither CLI produced a JSON report or a raw score. The continuation
wrapper completed with exit 0 after recording the two outcomes.
The unchanged reference SHA-256 is
5c7c89a3de8293a71f18fb961bb9cc9b2d540173335ac7cff74d413fc3e5c356.
The complete raw terminal receipt SHA-256 is
21cecfd9856393efe2593341c0fe1a62cc213d594d712be123e7ee11160f89d0.

C2 is retained as an inactive source archive. No linked comparison
was performed and the target earns zero function, code, data,
dependency or complete-unit credit. A new experiment needs evidence
explaining the remaining prologue order.

