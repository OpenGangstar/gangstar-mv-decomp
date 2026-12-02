/* _ZN12AIController8Decision3popEv
 * AIController::Decision::pop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55944
 * Address: 0x002c81b5  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: AIController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55944
 * Status: analysis listing
 */

002c81b4 <_ZN12AIController8Decision3popEv>:
  2c81b4:	b510      	push	{r4, lr}
  2c81b6:	6d83      	ldr	r3, [r0, #88]
  2c81b8:	1c04      	adds	r4, r0, #0
  2c81ba:	2000      	movs	r0, #0
  2c81bc:	2b00      	cmp	r3, #0
  2c81be:	dd09      	ble.n	2c81d4 <_ZN12AIController8Decision3popEv+0x20>
  2c81c0:	1e58      	subs	r0, r3, #1
  2c81c2:	00c0      	lsls	r0, r0, #3
  2c81c4:	1820      	adds	r0, r4, r0
  2c81c6:	2100      	movs	r1, #0
  2c81c8:	f001 fc82 	bl	2c9ad0 <_ZN13BehaviorState5resetEPK8Behavior>
  2c81cc:	6da3      	ldr	r3, [r4, #88]
  2c81ce:	2001      	movs	r0, #1
  2c81d0:	3b01      	subs	r3, #1
  2c81d2:	65a3      	str	r3, [r4, #88]
  2c81d4:	bd10      	pop	{r4, pc}
