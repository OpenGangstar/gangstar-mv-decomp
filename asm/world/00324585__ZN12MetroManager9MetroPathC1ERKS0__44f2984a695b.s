/* _ZN12MetroManager9MetroPathC1ERKS0_
 * MetroManager::MetroPath::MetroPath(MetroManager::MetroPath const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61152
 * Address: 0x00324585  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61152
 * Status: analysis listing
 */

00324584 <_ZN12MetroManager9MetroPathC1ERKS0_>:
  324584:	b570      	push	{r4, r5, r6, lr}
  324586:	680b      	ldr	r3, [r1, #0]
  324588:	1c04      	adds	r4, r0, #0
  32458a:	1c0d      	adds	r5, r1, #0
  32458c:	6003      	str	r3, [r0, #0]
  32458e:	684b      	ldr	r3, [r1, #4]
  324590:	6043      	str	r3, [r0, #4]
  324592:	688b      	ldr	r3, [r1, #8]
  324594:	6083      	str	r3, [r0, #8]
  324596:	68cb      	ldr	r3, [r1, #12]
  324598:	3110      	adds	r1, #16
  32459a:	60c3      	str	r3, [r0, #12]
  32459c:	3010      	adds	r0, #16
  32459e:	1c03      	adds	r3, r0, #0
  3245a0:	3310      	adds	r3, #16
  3245a2:	6263      	str	r3, [r4, #36]
  3245a4:	6a6a      	ldr	r2, [r5, #36]
  3245a6:	1c0b      	adds	r3, r1, #0
  3245a8:	3310      	adds	r3, #16
  3245aa:	6220      	str	r0, [r4, #32]
  3245ac:	429a      	cmp	r2, r3
  3245ae:	d000      	beq.n	3245b2 <_ZN12MetroManager9MetroPathC1ERKS0_+0x2e>
  3245b0:	6929      	ldr	r1, [r5, #16]
  3245b2:	6a2a      	ldr	r2, [r5, #32]
  3245b4:	f7ff ff92 	bl	3244dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE19_M_range_initializeEPKcS5_>
  3245b8:	1c29      	adds	r1, r5, #0
  3245ba:	1c20      	adds	r0, r4, #0
  3245bc:	3128      	adds	r1, #40
  3245be:	3028      	adds	r0, #40
  3245c0:	f7ff ffc0 	bl	324544 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  3245c4:	6b6b      	ldr	r3, [r5, #52]
  3245c6:	1c20      	adds	r0, r4, #0
  3245c8:	6363      	str	r3, [r4, #52]
  3245ca:	6bab      	ldr	r3, [r5, #56]
  3245cc:	63a3      	str	r3, [r4, #56]
  3245ce:	6beb      	ldr	r3, [r5, #60]
  3245d0:	63e3      	str	r3, [r4, #60]
  3245d2:	bd70      	pop	{r4, r5, r6, pc}
