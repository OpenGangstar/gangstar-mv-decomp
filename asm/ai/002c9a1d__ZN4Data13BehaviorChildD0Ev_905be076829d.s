/* _ZN4Data13BehaviorChildD0Ev
 * Data::BehaviorChild::~BehaviorChild()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69404
 * Address: 0x002c9a1d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:BehaviorChild:Data::BehaviorChild
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69404
 * Status: analysis listing
 */

002c9a1c <_ZN4Data13BehaviorChildD0Ev>:
  2c9a1c:	b510      	push	{r4, lr}
  2c9a1e:	4b08      	ldr	r3, [pc, #32]	(2c9a40 <_ZN4Data13BehaviorChildD0Ev+0x24>)
  2c9a20:	4a08      	ldr	r2, [pc, #32]	(2c9a44 <_ZN4Data13BehaviorChildD0Ev+0x28>)
  2c9a22:	1c04      	adds	r4, r0, #0
  2c9a24:	447b      	add	r3, pc
  2c9a26:	589a      	ldr	r2, [r3, r2]
  2c9a28:	3208      	adds	r2, #8
  2c9a2a:	6002      	str	r2, [r0, #0]
  2c9a2c:	68c0      	ldr	r0, [r0, #12]
  2c9a2e:	2800      	cmp	r0, #0
  2c9a30:	d001      	beq.n	2c9a36 <_ZN4Data13BehaviorChildD0Ev+0x1a>
  2c9a32:	f7b7 fcf1 	bl	281418 <_ZdaPv>
  2c9a36:	1c20      	adds	r0, r4, #0
  2c9a38:	f7b7 fcf4 	bl	281424 <_ZdlPv>
  2c9a3c:	1c20      	adds	r0, r4, #0
  2c9a3e:	bd10      	pop	{r4, pc}
  2c9a40:	003aa160 	.word	0x003aa160
  2c9a44:	00001240 	.word	0x00001240
