/* _Z15fs_get_eof_funcPv
 * fs_get_eof_func(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70490
 * Address: 0x00354a69  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:fs_get_eof_func; source-marker subsystem differs:ui
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70490
 * Status: analysis listing
 */

00354a68 <_Z15fs_get_eof_funcPv>:
  354a68:	b570      	push	{r4, r5, r6, lr}
  354a6a:	6803      	ldr	r3, [r0, #0]
  354a6c:	1c04      	adds	r4, r0, #0
  354a6e:	6a5b      	ldr	r3, [r3, #36]
  354a70:	4798      	blx	r3
  354a72:	6823      	ldr	r3, [r4, #0]
  354a74:	1c05      	adds	r5, r0, #0
  354a76:	1c20      	adds	r0, r4, #0
  354a78:	6a1b      	ldr	r3, [r3, #32]
  354a7a:	4798      	blx	r3
  354a7c:	1a28      	subs	r0, r5, r0
  354a7e:	4245      	negs	r5, r0
  354a80:	4168      	adcs	r0, r5
  354a82:	bd70      	pop	{r4, r5, r6, pc}
