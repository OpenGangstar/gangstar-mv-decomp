/* _ZN4Data13BehaviorChild8finalizeEv
 * Data::BehaviorChild::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46285
 * Address: 0x002c90b5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:BehaviorChild:Data::BehaviorChild
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46285
 * Status: analysis listing
 */

002c90b4 <_ZN4Data13BehaviorChild8finalizeEv>:
  2c90b4:	b510      	push	{r4, lr}
  2c90b6:	1c04      	adds	r4, r0, #0
  2c90b8:	68c0      	ldr	r0, [r0, #12]
  2c90ba:	2800      	cmp	r0, #0
  2c90bc:	d004      	beq.n	2c90c8 <_ZN4Data13BehaviorChild8finalizeEv+0x14>
  2c90be:	f7b8 f9ab 	bl	281418 <_ZdaPv>
  2c90c2:	2300      	movs	r3, #0
  2c90c4:	60e3      	str	r3, [r4, #12]
  2c90c6:	60a3      	str	r3, [r4, #8]
  2c90c8:	bd10      	pop	{r4, pc}
