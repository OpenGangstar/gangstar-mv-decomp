# Teleport::PairUpTeleports (nonmatching)

- Symbol: `_ZN8Teleport15PairUpTeleportsEv`, retail 0x32f664, 172 bytes, area world.
- Mode: miami_got_generic_v1 (GOT `s_teleports`; PLT `strlen`, `memcmp`).
- Best result (TeleportPairUp.cpp, got-tools-v2): size 176 vs 172,
  diff_bytes=139, first_non_reloc_diff=0xc. The inner loop and the tail match
  retail instruction for instruction.
- Remaining difference, in the prologue only: retail loads the vector start
  straight into r3 (`ldr r3,[r2]`, with r2 = &s_teleports), checks
  start != end, then does `mov fp, r3`. The compiled code loads the start into
  r1 and needs an extra `adds r3, r1, #0`. With that 2-byte copy the literal
  pool needs alignment padding, so the size grows by 4 and every later offset
  shifts.
- Key fix found: use signed `int length = strlen(name); int otherLength = strlen(otherName);`
  with `length == otherLength`. That keeps the first length in r8 for both
  memcmp calls, as retail does. With an unsigned length, or the operands
  swapped, the first length spills to the stack (180 bytes).
- Also tried: rewriting the outer loop as a while loop; no change.
