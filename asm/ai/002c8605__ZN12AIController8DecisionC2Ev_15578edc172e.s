/* _ZN12AIController8DecisionC2Ev
 * AIController::Decision::Decision()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47742
 * Address: 0x002c8605  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47742
 * Status: analysis listing
 */

002c8604 <_ZN12AIController8DecisionC2Ev>:
  2c8604:	b570      	push	{r4, r5, r6, lr}
  2c8606:	1c05      	adds	r5, r0, #0
  2c8608:	2400      	movs	r4, #0
  2c860a:	1928      	adds	r0, r5, r4
  2c860c:	3408      	adds	r4, #8
  2c860e:	f001 fa57 	bl	2c9ac0 <_ZN13BehaviorStateC1Ev>
  2c8612:	2c58      	cmp	r4, #88
  2c8614:	d1f9      	bne.n	2c860a <_ZN12AIController8DecisionC2Ev+0x6>
  2c8616:	2300      	movs	r3, #0
  2c8618:	1c28      	adds	r0, r5, #0
  2c861a:	65ab      	str	r3, [r5, #88]
  2c861c:	bd70      	pop	{r4, r5, r6, pc}
