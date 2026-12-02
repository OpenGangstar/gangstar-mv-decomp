/* _ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE
 * SideMission::disableCheckpoints(std::vector<Checkpoint*, std::allocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48593
 * Address: 0x002e3cb1  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48593
 * Status: analysis listing
 */

002e3cb0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE>:
  2e3cb0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e3cb2:	6803      	ldr	r3, [r0, #0]
  2e3cb4:	6841      	ldr	r1, [r0, #4]
  2e3cb6:	1c06      	adds	r6, r0, #0
  2e3cb8:	1aca      	subs	r2, r1, r3
  2e3cba:	1092      	asrs	r2, r2, #2
  2e3cbc:	2a00      	cmp	r2, #0
  2e3cbe:	d017      	beq.n	2e3cf0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE+0x40>
  2e3cc0:	2500      	movs	r5, #0
  2e3cc2:	2400      	movs	r4, #0
  2e3cc4:	27ac      	movs	r7, #172
  2e3cc6:	00ad      	lsls	r5, r5, #2
  2e3cc8:	5958      	ldr	r0, [r3, r5]
  2e3cca:	2800      	cmp	r0, #0
  2e3ccc:	d00a      	beq.n	2e3ce4 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE+0x34>
  2e3cce:	2100      	movs	r1, #0
  2e3cd0:	2201      	movs	r2, #1
  2e3cd2:	f7d2 fe33 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e3cd6:	6833      	ldr	r3, [r6, #0]
  2e3cd8:	5958      	ldr	r0, [r3, r5]
  2e3cda:	6803      	ldr	r3, [r0, #0]
  2e3cdc:	59db      	ldr	r3, [r3, r7]
  2e3cde:	4798      	blx	r3
  2e3ce0:	6833      	ldr	r3, [r6, #0]
  2e3ce2:	6871      	ldr	r1, [r6, #4]
  2e3ce4:	1aca      	subs	r2, r1, r3
  2e3ce6:	3401      	adds	r4, #1
  2e3ce8:	1092      	asrs	r2, r2, #2
  2e3cea:	1c25      	adds	r5, r4, #0
  2e3cec:	42a2      	cmp	r2, r4
  2e3cee:	d8ea      	bhi.n	2e3cc6 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE+0x16>
  2e3cf0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
