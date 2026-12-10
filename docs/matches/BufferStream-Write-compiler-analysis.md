# BufferStream::Write V2 RTL analysis

The coordinator's single GCC invocation returned 0. The emitted object matches both retained original objects byte for byte at SHA-256 `d44c879d9a1bd3a89bf569f5f45263894310c2b9aa500f206a7d840205a3ae10`. I rehashed all 61 recorded artifacts and all 68 postflight pins. The terminal records 55 numbered dumps, zero stdout bytes, 605 stderr bytes and no native queue block. Its SHA-256 is `8bc762c096fe7cab3ff38a66f6748c436f60fd69579215a4454275db56c40474`. The analysis is diagnostic and earns zero match credit. Terminal receipt (private `terminal.json`), [RTL evidence](BufferStream-Write-rtl-evidence.json)

## First extra tail

Optimized GIMPLE BB5 recomputes the end after ReserveBuffer and falls through to BB6. The non-owning over-capacity edge from BB4 enters that same BB6, where a PHI selects the end, followed by one size store and one position reload. BB7 is the separate within-capacity write-size path. Its store in GIMPLE and RTL precedes the duplication here. By `.192r.dce`, owning RTL UIDs 25, 27 and 28 perform the call, position reload and recomputation. The next block, BB6 at label UID29, is still shared with the no-call edge. Its six contiguous UIDs are 99, 100, 32, 101, 102 and 34. Optimized GIMPLE (private `BufferStreamWrite.cpp.129t.optimized`), RTL before reordering (private `BufferStreamWrite.cpp.192r.dce`)

`.193r.bbro` logs a final trace connection from BB5 to BB6, creation of cloned BB9, redirection of the owning fallthrough to BB9, and final trace order `2 3 4 6 8 7 5 9`. The printed final RTL renumbers the original shared, copy and owning-plus-clone blocks to BB5, BB6 and BB8 respectively. The original six UIDs remain consecutive. After recomputation UID28 the owning arm has six cloned UIDs 120Ã¢â‚¬â€œ125, then simple jump UID130 to copy label UID43. `.195r.split4` preserves this order. Block reorder dump (private `BufferStreamWrite.cpp.193r.bbro`), Pre-scheduler split (private `BufferStreamWrite.cpp.195r.split4`)

`.196r.sched2` places cloned size-offset setup UIDs 120 and 121 between owning reload UID27 and owning recompute UID28. The store and position reload stay after recomputation. That order persists through `.207r.shorten`, where UID134 has replaced UID130 and retains the branch to UID43. Scheduler dump (private `BufferStreamWrite.cpp.196r.sched2`), Final shortening dump (private `BufferStreamWrite.cpp.207r.shorten`)

## Exact RTL suffix

The corresponding RTL `set` patterns compare equal across all six original/clone pairs in both `.193r.bbro` and `.195r.split4`. The shared block has an ordinary fallthrough to label UID43. The owning block has a plain unconditional jump to the same label, which the upstream backward crossjump comparison skips. Immediately after cloning, the six matching patterns cover the entire update-only block from its head after notes and label. The owning block additionally contains the call, reload and recomputation. [GCC CFG cleanup](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/cfgcleanup.c)

| Operation | Shared UID | Owning UID | In the contiguous suffix after scheduling |
| --- | --- | --- | --- |
| Load 130 into r3 | 99 | 120 | No |
| Shift r3 to 1040 | 100 | 121 | No |
| Store r1 to size | 32 | 122 | Yes |
| Load 131 into r3 | 101 | 123 | Yes |
| Shift r3 to 1048 | 102 | 124 | Yes |
| Reload position into r2 | 34 | 125 | Yes |

After scheduling, the backward comparison matches all four rows marked Yes and then stops at shared UID100 (shift r3) versus owning UID28 (add r5 to r1). The four matches start within both blocks, so neither direction satisfies the whole-source-block exception. Under the upstream default of five matched RTL instructions, that post-scheduling suffix would fail the length test if submitted to crossjumping. The dumps provide no logged rejection at that threshold. In upstream 4.4.0 the block-reorder handler's post-copy cleanup passes `CLEANUP_EXPENSIVE`, and crossjumping requires the separate `CLEANUP_CROSSJUMP` flag. This accounts for the six-instruction suffix surviving the reorder pass without invoking the minimum-five explanation. [Block reorder handler](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/bb-reorder.c#L2072), [Distinct cleanup flags](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/basic-block.h#L750), [Parameter defaults](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/params.def#L371)

The two size-offset instructions occupy +94 and +96 in the retained object, the recomputation +98, and the four remaining duplicated instructions +100 through +106. The transfer from +108 goes to copy at +54. Retail recomputes at +94 and transfers from +96 to the shared size setup at +42. Eliminating the six duplicated Thumb halfwords moves the literal pool from +112 to +100 and explains the three changed load displacements at +26, +34 and +54.

## Single follow-up hypothesis

If authorized, compile the unchanged C2 source once with the same flags and `--param max-grow-copy-bb-insns=5`, retaining the diagnostic dumps. This tests the specific `copy_bb_p` growth guard. Upstream GCC 4.4 defaults to 8 and allows a size no greater than the Thumb unconditional branch minimum length times the multiplier on speed-optimized copying. Here the min branch encoding is 2 bytes and the six-instruction block weighs 12 bytes. Changing the multiplier from 8 to 5 should reduce the cap from 16 to 10 bytes while leaving trace reordering enabled. The original trace already connected `2 3 4 6 8 7 5` before copying the sole last block. The source-backed prediction is that the reduced cap removes just BB9 and requires the owning backward jump to shared label UID29, while keeping the hot path order. This does not establish which options the retail build used. [Copy predicate and size heuristic](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/bb-reorder.c#L1028), [Thumb unconditional branch encoding](https://raw.githubusercontent.com/gcc-mirror/gcc/releases/gcc-4.4.0/gcc/config/arm/arm.md#L7847)

The discriminators are a `.bbro` size rejection for BB6, no copied UID sequence, the unchanged earlier CFG, a 112-byte original selected body, exact non-relocation bytes, both canonical call relocations at +64/+88, and the retail literal consumers and pool at +100/+104/+108. A different result can reject the byte-level prediction while still confirming the duplication mechanism. This analysis created no source variant and made no native invocation.

## Preserved source

The unchanged C2 input is now retained at the byte-identical canonical [BufferStreamWrite.cpp](../../src/game/persistence/BufferStreamWrite.cpp), SHA-256 `1e9a53d9b57a9eb308e5fa9c1825dec86d9890f16edcdb8007e9896d779c2294`. At the requested pause it was not a production verification unit, and the parameter experiment had not been prepared or executed. Its exact flags before the two diagnostic switches were `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. The resumed parameter experiment and installed production result are recorded in [the match note](BufferStream-Write.md). The duplicate inactive source file was removed after verifying identical bytes, references and retained compiler evidence.
