/* _ZN12AIController8DecisionC1Ev
 * AIController::Decision::Decision()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52968
 * Address: 0x002c8551  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52968
 * Status: analysis listing
 */

002c8550 <_ZN12AIController8DecisionC1Ev>:
  2c8550:	b570      	push	{r4, r5, r6, lr}
  2c8552:	1c05      	adds	r5, r0, #0
  2c8554:	2400      	movs	r4, #0
  2c8556:	1928      	adds	r0, r5, r4
  2c8558:	3408      	adds	r4, #8
  2c855a:	f001 fab1 	bl	2c9ac0 <_ZN13BehaviorStateC1Ev>
  2c855e:	2c58      	cmp	r4, #88
  2c8560:	d1f9      	bne.n	2c8556 <_ZN12AIController8DecisionC1Ev+0x6>
  2c8562:	2300      	movs	r3, #0
  2c8564:	1c28      	adds	r0, r5, #0
  2c8566:	65ab      	str	r3, [r5, #88]
  2c8568:	bd70      	pop	{r4, r5, r6, pc}
