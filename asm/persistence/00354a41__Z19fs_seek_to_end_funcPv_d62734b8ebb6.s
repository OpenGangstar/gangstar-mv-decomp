/* _Z19fs_seek_to_end_funcPv
 * fs_seek_to_end_func(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54853
 * Address: 0x00354a41  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_seek_to_end_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54853
 * Status: analysis listing
 */

00354a40 <_Z19fs_seek_to_end_funcPv>:
  354a40:	b570      	push	{r4, r5, r6, lr}
  354a42:	6803      	ldr	r3, [r0, #0]
  354a44:	1c04      	adds	r4, r0, #0
  354a46:	699d      	ldr	r5, [r3, #24]
  354a48:	6a1b      	ldr	r3, [r3, #32]
  354a4a:	4798      	blx	r3
  354a4c:	2200      	movs	r2, #0
  354a4e:	1c01      	adds	r1, r0, #0
  354a50:	1c20      	adds	r0, r4, #0
  354a52:	47a8      	blx	r5
  354a54:	2001      	movs	r0, #1
  354a56:	4240      	negs	r0, r0
  354a58:	bd70      	pop	{r4, r5, r6, pc}
