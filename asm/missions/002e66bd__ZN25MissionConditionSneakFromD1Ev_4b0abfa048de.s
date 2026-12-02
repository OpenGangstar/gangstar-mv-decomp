/* _ZN25MissionConditionSneakFromD1Ev
 * MissionConditionSneakFrom::~MissionConditionSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66157
 * Address: 0x002e66bd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: MissionConditionSneakFrom.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66157
 * Status: analysis listing
 */

002e66bc <_ZN25MissionConditionSneakFromD1Ev>:
  2e66bc:	b570      	push	{r4, r5, r6, lr}
  2e66be:	4d0b      	ldr	r5, [pc, #44]	(2e66ec <_ZN25MissionConditionSneakFromD1Ev+0x30>)
  2e66c0:	4b0b      	ldr	r3, [pc, #44]	(2e66f0 <_ZN25MissionConditionSneakFromD1Ev+0x34>)
  2e66c2:	1c04      	adds	r4, r0, #0
  2e66c4:	447d      	add	r5, pc
  2e66c6:	58eb      	ldr	r3, [r5, r3]
  2e66c8:	2201      	movs	r2, #1
  2e66ca:	2100      	movs	r1, #0
  2e66cc:	3308      	adds	r3, #8
  2e66ce:	6003      	str	r3, [r0, #0]
  2e66d0:	6840      	ldr	r0, [r0, #4]
  2e66d2:	f7d0 f933 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e66d6:	2101      	movs	r1, #1
  2e66d8:	6860      	ldr	r0, [r4, #4]
  2e66da:	4249      	negs	r1, r1
  2e66dc:	f7bb faf8 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e66e0:	4b04      	ldr	r3, [pc, #16]	(2e66f4 <_ZN25MissionConditionSneakFromD1Ev+0x38>)
  2e66e2:	1c20      	adds	r0, r4, #0
  2e66e4:	58eb      	ldr	r3, [r5, r3]
  2e66e6:	3308      	adds	r3, #8
  2e66e8:	6023      	str	r3, [r4, #0]
  2e66ea:	bd70      	pop	{r4, r5, r6, pc}
  2e66ec:	0038d4c0 	.word	0x0038d4c0
  2e66f0:	00003210 	.word	0x00003210
  2e66f4:	00001f1c 	.word	0x00001f1c
