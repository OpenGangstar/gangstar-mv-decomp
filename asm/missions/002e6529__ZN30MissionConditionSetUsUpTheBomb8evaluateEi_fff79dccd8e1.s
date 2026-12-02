/* _ZN30MissionConditionSetUsUpTheBomb8evaluateEi
 * MissionConditionSetUsUpTheBomb::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61202
 * Address: 0x002e6529  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSetUsUpTheBomb
 * Source file candidate: MissionConditionSetUsUpTheBomb.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61202
 * Status: analysis listing
 */

002e6528 <_ZN30MissionConditionSetUsUpTheBomb8evaluateEi>:
  2e6528:	b510      	push	{r4, lr}
  2e652a:	1c04      	adds	r4, r0, #0
  2e652c:	f7ff faf6 	bl	2e5b1c <_ZN23MissionConditionBeQuick8evaluateEi>
  2e6530:	2301      	movs	r3, #1
  2e6532:	2800      	cmp	r0, #0
  2e6534:	d105      	bne.n	2e6542 <_ZN30MissionConditionSetUsUpTheBomb8evaluateEi+0x1a>
  2e6536:	68a0      	ldr	r0, [r4, #8]
  2e6538:	2101      	movs	r1, #1
  2e653a:	2201      	movs	r2, #1
  2e653c:	f068 ff70 	bl	34f420 <_ZN7Vehicle7explodeEbb>
  2e6540:	2300      	movs	r3, #0
  2e6542:	1c18      	adds	r0, r3, #0
  2e6544:	bd10      	pop	{r4, pc}
