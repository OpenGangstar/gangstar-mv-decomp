/* _ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE
 * SideMission::isInCheckpointsRange(glitch::core::vector3d<float>, std::vector<Checkpoint*, std::allocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53725
 * Address: 0x002e40b5  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53725
 * Status: analysis listing
 */

002e40b4 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE>:
  2e40b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e40b6:	684a      	ldr	r2, [r1, #4]
  2e40b8:	680b      	ldr	r3, [r1, #0]
  2e40ba:	b085      	sub	sp, #20
  2e40bc:	1c05      	adds	r5, r0, #0
  2e40be:	1ad2      	subs	r2, r2, r3
  2e40c0:	1092      	asrs	r2, r2, #2
  2e40c2:	1c0e      	adds	r6, r1, #0
  2e40c4:	2a00      	cmp	r2, #0
  2e40c6:	d01a      	beq.n	2e40fe <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE+0x4a>
  2e40c8:	2200      	movs	r2, #0
  2e40ca:	2700      	movs	r7, #0
  2e40cc:	ac01      	add	r4, sp, #4
  2e40ce:	e007      	b.n	2e40e0 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE+0x2c>
  2e40d0:	6871      	ldr	r1, [r6, #4]
  2e40d2:	6833      	ldr	r3, [r6, #0]
  2e40d4:	3701      	adds	r7, #1
  2e40d6:	1c3a      	adds	r2, r7, #0
  2e40d8:	1ac9      	subs	r1, r1, r3
  2e40da:	1089      	asrs	r1, r1, #2
  2e40dc:	42b9      	cmp	r1, r7
  2e40de:	d90e      	bls.n	2e40fe <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE+0x4a>
  2e40e0:	6829      	ldr	r1, [r5, #0]
  2e40e2:	0092      	lsls	r2, r2, #2
  2e40e4:	1c20      	adds	r0, r4, #0
  2e40e6:	6021      	str	r1, [r4, #0]
  2e40e8:	6869      	ldr	r1, [r5, #4]
  2e40ea:	6061      	str	r1, [r4, #4]
  2e40ec:	68a9      	ldr	r1, [r5, #8]
  2e40ee:	60a1      	str	r1, [r4, #8]
  2e40f0:	5899      	ldr	r1, [r3, r2]
  2e40f2:	f7ff ff93 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e40f6:	2800      	cmp	r0, #0
  2e40f8:	d0ea      	beq.n	2e40d0 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE+0x1c>
  2e40fa:	2001      	movs	r0, #1
  2e40fc:	e000      	b.n	2e4100 <_ZN11SideMission20isInCheckpointsRangeEN6glitch4core8vector3dIfEERSt6vectorIP10CheckpointSaIS6_EE+0x4c>
  2e40fe:	2000      	movs	r0, #0
  2e4100:	b005      	add	sp, #20
  2e4102:	bdf0      	pop	{r4, r5, r6, r7, pc}
