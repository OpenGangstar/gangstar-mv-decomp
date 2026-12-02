/* _ZNK7Vehicle15getDoorPositionEi
 * Vehicle::getDoorPosition(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55827
 * Address: 0x00346c19  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55827
 * Status: analysis listing
 */

00346c18 <_ZNK7Vehicle15getDoorPositionEi>:
  346c18:	b570      	push	{r4, r5, r6, lr}
  346c1a:	1c04      	adds	r4, r0, #0
  346c1c:	1c0e      	adds	r6, r1, #0
  346c1e:	1c08      	adds	r0, r1, #0
  346c20:	1c11      	adds	r1, r2, #0
  346c22:	1c15      	adds	r5, r2, #0
  346c24:	f7ff ff2c 	bl	346a80 <_ZNK7Vehicle12getDoorDummyEi>
  346c28:	2800      	cmp	r0, #0
  346c2a:	d009      	beq.n	346c40 <_ZNK7Vehicle15getDoorPositionEi+0x28>
  346c2c:	1c29      	adds	r1, r5, #0
  346c2e:	1c30      	adds	r0, r6, #0
  346c30:	f7ff ff26 	bl	346a80 <_ZNK7Vehicle12getDoorDummyEi>
  346c34:	1c01      	adds	r1, r0, #0
  346c36:	1c20      	adds	r0, r4, #0
  346c38:	f0a2 fcb2 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  346c3c:	1c20      	adds	r0, r4, #0
  346c3e:	bd70      	pop	{r4, r5, r6, pc}
  346c40:	4b02      	ldr	r3, [pc, #8]	(346c4c <_ZNK7Vehicle15getDoorPositionEi+0x34>)
  346c42:	6023      	str	r3, [r4, #0]
  346c44:	6063      	str	r3, [r4, #4]
  346c46:	60a3      	str	r3, [r4, #8]
  346c48:	e7f8      	b.n	346c3c <_ZNK7Vehicle15getDoorPositionEi+0x24>
  346c4a:	46c0      	nop			(mov r8, r8)
  346c4c:	bf800000 	.word	0xbf800000
