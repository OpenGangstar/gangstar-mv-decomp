/* _ZN5TrailD1Ev
 * Trail::~Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57618
 * Address: 0x002e1dc5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57618
 * Status: analysis listing
 */

002e1dc4 <_ZN5TrailD1Ev>:
  2e1dc4:	b510      	push	{r4, lr}
  2e1dc6:	4b0c      	ldr	r3, [pc, #48]	(2e1df8 <_ZN5TrailD1Ev+0x34>)
  2e1dc8:	4a0c      	ldr	r2, [pc, #48]	(2e1dfc <_ZN5TrailD1Ev+0x38>)
  2e1dca:	1c04      	adds	r4, r0, #0
  2e1dcc:	447b      	add	r3, pc
  2e1dce:	589a      	ldr	r2, [r3, r2]
  2e1dd0:	3208      	adds	r2, #8
  2e1dd2:	6002      	str	r2, [r0, #0]
  2e1dd4:	f7ff ffae 	bl	2e1d34 <_ZN5Trail7CleanUpEv>
  2e1dd8:	6d20      	ldr	r0, [r4, #80]
  2e1dda:	2800      	cmp	r0, #0
  2e1ddc:	d001      	beq.n	2e1de2 <_ZN5TrailD1Ev+0x1e>
  2e1dde:	f7a0 f985 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1de2:	6ce0      	ldr	r0, [r4, #76]
  2e1de4:	2800      	cmp	r0, #0
  2e1de6:	d001      	beq.n	2e1dec <_ZN5TrailD1Ev+0x28>
  2e1de8:	f7a0 f980 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1dec:	1c20      	adds	r0, r4, #0
  2e1dee:	3048      	adds	r0, #72
  2e1df0:	f7a1 fee8 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e1df4:	1c20      	adds	r0, r4, #0
  2e1df6:	bd10      	pop	{r4, pc}
  2e1df8:	00391db8 	.word	0x00391db8
  2e1dfc:	00001680 	.word	0x00001680
