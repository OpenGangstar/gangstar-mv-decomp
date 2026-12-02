/* _ZN5TrailD2Ev
 * Trail::~Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67074
 * Address: 0x002e1e15  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67074
 * Status: analysis listing
 */

002e1e14 <_ZN5TrailD2Ev>:
  2e1e14:	b510      	push	{r4, lr}
  2e1e16:	4b0c      	ldr	r3, [pc, #48]	(2e1e48 <_ZN5TrailD2Ev+0x34>)
  2e1e18:	4a0c      	ldr	r2, [pc, #48]	(2e1e4c <_ZN5TrailD2Ev+0x38>)
  2e1e1a:	1c04      	adds	r4, r0, #0
  2e1e1c:	447b      	add	r3, pc
  2e1e1e:	589a      	ldr	r2, [r3, r2]
  2e1e20:	3208      	adds	r2, #8
  2e1e22:	6002      	str	r2, [r0, #0]
  2e1e24:	f7ff ff86 	bl	2e1d34 <_ZN5Trail7CleanUpEv>
  2e1e28:	6d20      	ldr	r0, [r4, #80]
  2e1e2a:	2800      	cmp	r0, #0
  2e1e2c:	d001      	beq.n	2e1e32 <_ZN5TrailD2Ev+0x1e>
  2e1e2e:	f7a0 f95d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1e32:	6ce0      	ldr	r0, [r4, #76]
  2e1e34:	2800      	cmp	r0, #0
  2e1e36:	d001      	beq.n	2e1e3c <_ZN5TrailD2Ev+0x28>
  2e1e38:	f7a0 f958 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1e3c:	1c20      	adds	r0, r4, #0
  2e1e3e:	3048      	adds	r0, #72
  2e1e40:	f7a1 fec0 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e1e44:	1c20      	adds	r0, r4, #0
  2e1e46:	bd10      	pop	{r4, pc}
  2e1e48:	00391d68 	.word	0x00391d68
  2e1e4c:	00001680 	.word	0x00001680
