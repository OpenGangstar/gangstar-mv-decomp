/* _Z12fs_read_funcPviS_
 * fs_read_func(void*, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67386
 * Address: 0x003549f9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_read_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67386
 * Status: analysis listing
 */

003549f8 <_Z12fs_read_funcPviS_>:
  3549f8:	b570      	push	{r4, r5, r6, lr}
  3549fa:	6813      	ldr	r3, [r2, #0]
  3549fc:	1c05      	adds	r5, r0, #0
  3549fe:	1c0c      	adds	r4, r1, #0
  354a00:	68db      	ldr	r3, [r3, #12]
  354a02:	1c29      	adds	r1, r5, #0
  354a04:	1c10      	adds	r0, r2, #0
  354a06:	1c22      	adds	r2, r4, #0
  354a08:	4798      	blx	r3
  354a0a:	bd70      	pop	{r4, r5, r6, pc}
