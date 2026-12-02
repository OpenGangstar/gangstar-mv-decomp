/* _Z13fs_close_funcPv
 * fs_close_func(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54936
 * Address: 0x00354a85  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_close_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54936
 * Status: analysis listing
 */

00354a84 <_Z13fs_close_funcPv>:
  354a84:	b570      	push	{r4, r5, r6, lr}
  354a86:	6803      	ldr	r3, [r0, #0]
  354a88:	1c04      	adds	r4, r0, #0
  354a8a:	6a5b      	ldr	r3, [r3, #36]
  354a8c:	4798      	blx	r3
  354a8e:	6823      	ldr	r3, [r4, #0]
  354a90:	1c06      	adds	r6, r0, #0
  354a92:	1c20      	adds	r0, r4, #0
  354a94:	6a1b      	ldr	r3, [r3, #32]
  354a96:	4798      	blx	r3
  354a98:	1c05      	adds	r5, r0, #0
  354a9a:	1c20      	adds	r0, r4, #0
  354a9c:	f72d fb26 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  354aa0:	1b70      	subs	r0, r6, r5
  354aa2:	4245      	negs	r5, r0
  354aa4:	4168      	adcs	r0, r5
  354aa6:	4240      	negs	r0, r0
  354aa8:	bd70      	pop	{r4, r5, r6, pc}
