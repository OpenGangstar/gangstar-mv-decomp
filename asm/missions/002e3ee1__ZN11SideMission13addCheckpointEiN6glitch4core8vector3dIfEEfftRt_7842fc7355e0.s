/* _ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt
 * SideMission::addCheckpoint(int, glitch::core::vector3d<float>, float, float, unsigned short, unsigned short&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68675
 * Address: 0x002e3ee1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68675
 * Status: analysis listing
 */

002e3ee0 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt>:
  2e3ee0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3ee2:	b087      	sub	sp, #28
  2e3ee4:	ad03      	add	r5, sp, #12
  2e3ee6:	1c0f      	adds	r7, r1, #0
  2e3ee8:	a90c      	add	r1, sp, #48
  2e3eea:	1c06      	adds	r6, r0, #0
  2e3eec:	8809      	ldrh	r1, [r1, #0]
  2e3eee:	1c28      	adds	r0, r5, #0
  2e3ef0:	9200      	str	r2, [sp, #0]
  2e3ef2:	9301      	str	r3, [sp, #4]
  2e3ef4:	9a0d      	ldr	r2, [sp, #52]
  2e3ef6:	1c3b      	adds	r3, r7, #0
  2e3ef8:	4c0d      	ldr	r4, [pc, #52]	(2e3f30 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt+0x50>)
  2e3efa:	f7cb fca3 	bl	2af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>
  2e3efe:	4b0d      	ldr	r3, [pc, #52]	(2e3f34 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt+0x54>)
  2e3f00:	447c      	add	r4, pc
  2e3f02:	1c31      	adds	r1, r6, #0
  2e3f04:	58e3      	ldr	r3, [r4, r3]
  2e3f06:	6818      	ldr	r0, [r3, #0]
  2e3f08:	f7ba ff52 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  2e3f0c:	6803      	ldr	r3, [r0, #0]
  2e3f0e:	1c04      	adds	r4, r0, #0
  2e3f10:	1c29      	adds	r1, r5, #0
  2e3f12:	6edb      	ldr	r3, [r3, #108]
  2e3f14:	4798      	blx	r3
  2e3f16:	6822      	ldr	r2, [r4, #0]
  2e3f18:	23a8      	movs	r3, #168
  2e3f1a:	1c20      	adds	r0, r4, #0
  2e3f1c:	58d3      	ldr	r3, [r2, r3]
  2e3f1e:	4798      	blx	r3
  2e3f20:	1c20      	adds	r0, r4, #0
  2e3f22:	2101      	movs	r1, #1
  2e3f24:	2201      	movs	r2, #1
  2e3f26:	f7d2 fd09 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e3f2a:	b007      	add	sp, #28
  2e3f2c:	1c20      	adds	r0, r4, #0
  2e3f2e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3f30:	0038fc84 	.word	0x0038fc84
  2e3f34:	000021ac 	.word	0x000021ac
