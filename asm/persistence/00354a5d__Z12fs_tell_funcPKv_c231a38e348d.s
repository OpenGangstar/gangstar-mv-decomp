/* _Z12fs_tell_funcPKv
 * fs_tell_func(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56461
 * Address: 0x00354a5d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_tell_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56461
 * Status: analysis listing
 */

00354a5c <_Z12fs_tell_funcPKv>:
  354a5c:	b510      	push	{r4, lr}
  354a5e:	6803      	ldr	r3, [r0, #0]
  354a60:	6a5b      	ldr	r3, [r3, #36]
  354a62:	4798      	blx	r3
  354a64:	bd10      	pop	{r4, pc}
