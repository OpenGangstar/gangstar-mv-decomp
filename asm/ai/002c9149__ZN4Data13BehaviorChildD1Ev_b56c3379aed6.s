/* _ZN4Data13BehaviorChildD1Ev
 * Data::BehaviorChild::~BehaviorChild()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52860
 * Address: 0x002c9149  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:BehaviorChild:Data::BehaviorChild
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52860
 * Status: analysis listing
 */

002c9148 <_ZN4Data13BehaviorChildD1Ev>:
  2c9148:	b510      	push	{r4, lr}
  2c914a:	4b07      	ldr	r3, [pc, #28]	(2c9168 <_ZN4Data13BehaviorChildD1Ev+0x20>)
  2c914c:	4a07      	ldr	r2, [pc, #28]	(2c916c <_ZN4Data13BehaviorChildD1Ev+0x24>)
  2c914e:	1c04      	adds	r4, r0, #0
  2c9150:	447b      	add	r3, pc
  2c9152:	589a      	ldr	r2, [r3, r2]
  2c9154:	3208      	adds	r2, #8
  2c9156:	6002      	str	r2, [r0, #0]
  2c9158:	68c0      	ldr	r0, [r0, #12]
  2c915a:	2800      	cmp	r0, #0
  2c915c:	d001      	beq.n	2c9162 <_ZN4Data13BehaviorChildD1Ev+0x1a>
  2c915e:	f7b8 f95b 	bl	281418 <_ZdaPv>
  2c9162:	1c20      	adds	r0, r4, #0
  2c9164:	bd10      	pop	{r4, pc}
  2c9166:	46c0      	nop			(mov r8, r8)
  2c9168:	003aaa34 	.word	0x003aaa34
  2c916c:	00001240 	.word	0x00001240
