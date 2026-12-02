/* _ZN15BehaviorManager8tearDownEv
 * BehaviorManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50041
 * Address: 0x002c91fd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50041
 * Status: analysis listing
 */

002c91fc <_ZN15BehaviorManager8tearDownEv>:
  2c91fc:	b570      	push	{r4, r5, r6, lr}
  2c91fe:	4c08      	ldr	r4, [pc, #32]	(2c9220 <_ZN15BehaviorManager8tearDownEv+0x24>)
  2c9200:	4e08      	ldr	r6, [pc, #32]	(2c9224 <_ZN15BehaviorManager8tearDownEv+0x28>)
  2c9202:	447c      	add	r4, pc
  2c9204:	59a3      	ldr	r3, [r4, r6]
  2c9206:	681d      	ldr	r5, [r3, #0]
  2c9208:	2d00      	cmp	r5, #0
  2c920a:	d005      	beq.n	2c9218 <_ZN15BehaviorManager8tearDownEv+0x1c>
  2c920c:	1c28      	adds	r0, r5, #0
  2c920e:	f7ff ff7b 	bl	2c9108 <_ZN15BehaviorManagerD1Ev>
  2c9212:	1c28      	adds	r0, r5, #0
  2c9214:	f7b8 f906 	bl	281424 <_ZdlPv>
  2c9218:	59a3      	ldr	r3, [r4, r6]
  2c921a:	2200      	movs	r2, #0
  2c921c:	601a      	str	r2, [r3, #0]
  2c921e:	bd70      	pop	{r4, r5, r6, pc}
  2c9220:	003aa982 	.word	0x003aa982
  2c9224:	000029c4 	.word	0x000029c4
