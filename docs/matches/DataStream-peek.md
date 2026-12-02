# DataStream two- and four-byte peeks

Research targets are `_ZN10DataStream5Peek2Ev`, Thumb 0x3697e9, 48 bytes,
and `_ZN10DataStream5Peek4Ev`, Thumb 0x369819, 60 bytes. Combined proposed
extent is 108 bytes. The current main verification configuration and
cross-game database were checked before selection; neither target was
already verified or included in another active assignment. This source
preparation alone establishes no new match credit.

Pinned Miami SHA-256:
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
The complete Peek2 retail hash is
137511ca7f3cc858afdc923b2d07bb450c609a8f45554ed687d284d5731f494a.
The complete Peek4 retail hash is
1e1757fca9bbcc11352656517aa61b515676d451d67529cad08d82ea370aa0c0.

## Evidence before source

Fresh actual Ghidra MCP retrieved program identity, complete memory,
all 24/30 instructions, signatures, decompilation, incoming references,
call graphs and outgoing references from every target instruction.
Both complete memory spans exactly equal their pinned ELF symbols.
Ghidra instruction addresses are retail even addresses plus 0x10000.
No incoming-reference/caller pagination remains truncated. MCP records
zero direct callers for Peek2 and three for Peek4; these counts do not
rule out indirect or unrecognized calls. Local raw capture is
build/datastream-peek-mcp.json.

Peek2 saves r4/r5/lr and allocates 12 further bytes; its unsigned-short
local is at final sp+6. Peek4 saves r4/lr and allocates 8 further bytes;
its integer local is at final sp+4. Both preserve the wrapper receiver,
load the underlying Stream pointer from this+8, call that stream's
virtual Peek at address-point+32 with the local address and size 2/4,
ignore its return count, then inspect the wrapper's swap flag at +12.
The false path returns the loaded value. The true path swaps two or
four bytes. Peek2 returns a zero-extended 16-bit word; Peek4 returns
the complete 32-bit payload. Neither initializes the local beforehand.
No return-count checks or replacement short-read policy are added.

Each body has one indirect BLX, local conditional/return branches, and
no direct calls, literals, strings, global references, GOT operations
or proposed external bindings. Complete return instructions are included
in the symbol extents. Signedness and source int return declarations
follow WCH; the raw word load does not by itself recover every API type.

The related DataStream constructor, both complete 44-byte Stream and
DataStream vtables, and Stream::Peek(void*,int) were freshly inspected.
They corroborate wrapped pointer +8, swap flag +12 and virtual Peek
slot 32. The inherited Stream::Peek implementation calls Tell at slot
24, Read at 12 and Seek at 20, returning the Read count after restoring
the saved position. The selected typed methods still dispatch virtually;
an arbitrary underlying override's runtime behavior is not proved here.
Ghidra's generic receiver/argument labels are not used as recovered C++
declarations.

## Reference and readable candidate

The source adapts gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h and Stream.h. License
is retained in src/game/rendering/WCH-LICENSE.txt. Cross-game target
indices 8367/8368 map uniquely by symbol to WCH 12510/12507, both marked
matched game code. Those are source leads, not byte-identity proof.

The candidate is src/game/persistence/DataStreamPeek.cpp. The two-byte
swap uses unsigned shift operands and final unsigned-short truncation,
as independently established for Miami's matched short reader. The
four-byte swap groups its outer bytes before the middle-byte terms,
following the actual target order and verified integer/float readers.
The signed shift/mask idiom follows the legacy reference and compiler
profile; portability to arbitrary compilers or language modes is not
established by this research.

The ordinary virtual destructor and observed preceding methods are
declared solely to express the complete slot ordering through Peek.
No destructor, vtable body or guessed virtual slot is emitted. Natural
storage places the open flag at +4, wrapped pointer at +8 and swap flag
at +12. This isolated view does not resolve complete class declarations,
all original methods or ODR consistency with earlier units. No common
header migration or Ghidra type installation is included.

The local proposed unit is build/datastream-peek-units.json, with only
these two code symbols and no external bindings. Flags are the established
GCC 4.4.0 Thumb flags plus -mtune=xscale and -fno-tree-reassoc, supported
by closely related byte-permutation units and independently tested below.

## Completed verification

Two meaningful candidates were tested after the explicit coordinator
compiler gate. Candidate 1 already matched Peek4's complete 60-byte object.
Peek2 had the correct 48-byte size and all matching instructions except
the order/registers of the left/right shifts in its swap branch. Candidate
2 reverses those two unsigned shift terms in the readable expression.
With reassociation disabled, GCC emits the observed logical-right shift
first. No source changes were made to the already matching Peek4.

Both use the same flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-tree-reassoc
```

The scoped harness imports the current coordinator tools, selects only
the proposed pair and writes build/datapeek. Successful terminal output:

```text
OK _ZN10DataStream5Peek2Ev: 48 bytes at 0x3697e9 (compiled and linked)
OK _ZN10DataStream5Peek4Ev: 60 bytes at 0x369819 (compiled and linked)
```

Complete compiler-object symbols and original linked symbols equal the
retail hashes above. Both have the original Thumb mode and exact retail
placements; neither contains a call or data relocation. The selected
sections contain only their 48/60-byte symbols. A separately linked
reference object was also checked against all original 108 retail bytes.
No helper body, vtable or dependency bytes earn credit.

Objdiff 3.8.1 raw-object comparison reports 100% fuzzy match, 108/108
code bytes and 2/2 functions in build/datapeek/object-objdiff.json.
Separately generated diagnostic linked-symbol views also report 100%
in build/datapeek/linked-view-objdiff.json. The coordinator's strict view
helper changes only section names/addresses in separate copies, after
the original linked-byte proofs; every selected instruction byte, mode,
size and ABI header is checked unchanged. The views are zero-based solely
for objdiff compatibility. They do not independently prove retail address
placement or replace the original object/linker images as match evidence.
Diagnostic provenance is explicitly zero-credit.

Record proposal is build/datastream-peek-records.json. The successful
terminal log is build/datapeek-candidate2.log. Transient Cygwin fork
warnings recovered through internal retries; the final verifier returned
success. No source changes compensated for those environmental warnings.
The compiler gate was released after reference and diagnostic-copy tool
processes reached terminal completion.

This establishes two selected game bodies totaling 108 bytes, with no
data/context/full-unit credit. Runtime short-read behavior, complete class
definitions, original translation units and portable signed-shift semantics
remain outside the proof. No shared headers, tools, configuration, Ghidra
entries, commits or prior submissions changed for this assignment.

## Coordinator integration

The coordinator refreshed live MCP context and independently reran the complete
pinned-retail record and rebuild. Checkpoint, SceneCamera, Peek2, Peek4 and
Weapon reproduce all 392 selected bytes while preserving the previous 97 game
matches. Coverage is 102 of 8,045 functions and 2,336 of 918,742 code bytes.
Data, dependencies, padding and complete units earn zero additional credit.
All five functions pass the full project objdiff report at 100%; the record
readers use original linked images and the peeks use the raw object.
Confirmed comments were appended through MCP and read back without replacing
existing comments or installing speculative shared types/signatures.
Independent reviews validated selected bytes, canonical calls, dependencies,
source provenance and ABI limitations. Vehicle remains uncompiled research.
