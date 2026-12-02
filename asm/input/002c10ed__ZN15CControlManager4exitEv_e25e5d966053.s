/* _ZN15CControlManager4exitEv
 * CControlManager::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61136
 * Address: 0x002c10ed  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61136
 * Status: analysis listing
 */

002c10ec <_ZN15CControlManager4exitEv>:
  2c10ec:	b510      	push	{r4, lr}
  2c10ee:	1c04      	adds	r4, r0, #0
  2c10f0:	6800      	ldr	r0, [r0, #0]
  2c10f2:	2800      	cmp	r0, #0
  2c10f4:	d006      	beq.n	2c1104 <_ZN15CControlManager4exitEv+0x18>
  2c10f6:	6803      	ldr	r3, [r0, #0]
  2c10f8:	6a1b      	ldr	r3, [r3, #32]
  2c10fa:	4798      	blx	r3
  2c10fc:	6820      	ldr	r0, [r4, #0]
  2c10fe:	6803      	ldr	r3, [r0, #0]
  2c1100:	691b      	ldr	r3, [r3, #16]
  2c1102:	4798      	blx	r3
  2c1104:	2300      	movs	r3, #0
  2c1106:	2201      	movs	r2, #1
  2c1108:	61e3      	str	r3, [r4, #28]
  2c110a:	6223      	str	r3, [r4, #32]
  2c110c:	76a2      	strb	r2, [r4, #26]
  2c110e:	76e3      	strb	r3, [r4, #27]
  2c1110:	bd10      	pop	{r4, pc}
