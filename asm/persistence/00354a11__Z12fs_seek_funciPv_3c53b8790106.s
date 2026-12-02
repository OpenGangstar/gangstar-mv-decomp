/* _Z12fs_seek_funciPv
 * fs_seek_func(int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66662
 * Address: 0x00354a11  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_seek_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66662
 * Status: analysis listing
 */

00354a10 <_Z12fs_seek_funciPv>:
  354a10:	b570      	push	{r4, r5, r6, lr}
  354a12:	680b      	ldr	r3, [r1, #0]
  354a14:	1c02      	adds	r2, r0, #0
  354a16:	1c0c      	adds	r4, r1, #0
  354a18:	699b      	ldr	r3, [r3, #24]
  354a1a:	1c08      	adds	r0, r1, #0
  354a1c:	1c11      	adds	r1, r2, #0
  354a1e:	2200      	movs	r2, #0
  354a20:	4798      	blx	r3
  354a22:	6823      	ldr	r3, [r4, #0]
  354a24:	1c20      	adds	r0, r4, #0
  354a26:	6a5b      	ldr	r3, [r3, #36]
  354a28:	4798      	blx	r3
  354a2a:	6823      	ldr	r3, [r4, #0]
  354a2c:	1c05      	adds	r5, r0, #0
  354a2e:	1c20      	adds	r0, r4, #0
  354a30:	6a1b      	ldr	r3, [r3, #32]
  354a32:	4798      	blx	r3
  354a34:	1a28      	subs	r0, r5, r0
  354a36:	4245      	negs	r5, r0
  354a38:	4168      	adcs	r0, r5
  354a3a:	4240      	negs	r0, r0
  354a3c:	bd70      	pop	{r4, r5, r6, pc}
