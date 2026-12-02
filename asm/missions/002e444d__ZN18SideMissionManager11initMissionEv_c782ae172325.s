/* _ZN18SideMissionManager11initMissionEv
 * SideMissionManager::initMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62532
 * Address: 0x002e444d  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62532
 * Status: analysis listing
 */

002e444c <_ZN18SideMissionManager11initMissionEv>:
  2e444c:	b510      	push	{r4, lr}
  2e444e:	4c14      	ldr	r4, [pc, #80]	(2e44a0 <_ZN18SideMissionManager11initMissionEv+0x54>)
  2e4450:	4b14      	ldr	r3, [pc, #80]	(2e44a4 <_ZN18SideMissionManager11initMissionEv+0x58>)
  2e4452:	447c      	add	r4, pc
  2e4454:	58e3      	ldr	r3, [r4, r3]
  2e4456:	6818      	ldr	r0, [r3, #0]
  2e4458:	6803      	ldr	r3, [r0, #0]
  2e445a:	6c5b      	ldr	r3, [r3, #68]
  2e445c:	4798      	blx	r3
  2e445e:	2800      	cmp	r0, #0
  2e4460:	d007      	beq.n	2e4472 <_ZN18SideMissionManager11initMissionEv+0x26>
  2e4462:	f7bd fc1d 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2e4466:	284a      	cmp	r0, #74
  2e4468:	d012      	beq.n	2e4490 <_ZN18SideMissionManager11initMissionEv+0x44>
  2e446a:	28f2      	cmp	r0, #242
  2e446c:	d002      	beq.n	2e4474 <_ZN18SideMissionManager11initMissionEv+0x28>
  2e446e:	2805      	cmp	r0, #5
  2e4470:	d007      	beq.n	2e4482 <_ZN18SideMissionManager11initMissionEv+0x36>
  2e4472:	bd10      	pop	{r4, pc}
  2e4474:	4a0c      	ldr	r2, [pc, #48]	(2e44a8 <_ZN18SideMissionManager11initMissionEv+0x5c>)
  2e4476:	4b0d      	ldr	r3, [pc, #52]	(2e44ac <_ZN18SideMissionManager11initMissionEv+0x60>)
  2e4478:	58a2      	ldr	r2, [r4, r2]
  2e447a:	58e3      	ldr	r3, [r4, r3]
  2e447c:	6812      	ldr	r2, [r2, #0]
  2e447e:	601a      	str	r2, [r3, #0]
  2e4480:	e7f7      	b.n	2e4472 <_ZN18SideMissionManager11initMissionEv+0x26>
  2e4482:	4a0b      	ldr	r2, [pc, #44]	(2e44b0 <_ZN18SideMissionManager11initMissionEv+0x64>)
  2e4484:	4b09      	ldr	r3, [pc, #36]	(2e44ac <_ZN18SideMissionManager11initMissionEv+0x60>)
  2e4486:	58a2      	ldr	r2, [r4, r2]
  2e4488:	58e3      	ldr	r3, [r4, r3]
  2e448a:	6812      	ldr	r2, [r2, #0]
  2e448c:	601a      	str	r2, [r3, #0]
  2e448e:	e7f0      	b.n	2e4472 <_ZN18SideMissionManager11initMissionEv+0x26>
  2e4490:	4a08      	ldr	r2, [pc, #32]	(2e44b4 <_ZN18SideMissionManager11initMissionEv+0x68>)
  2e4492:	4b06      	ldr	r3, [pc, #24]	(2e44ac <_ZN18SideMissionManager11initMissionEv+0x60>)
  2e4494:	58a2      	ldr	r2, [r4, r2]
  2e4496:	58e3      	ldr	r3, [r4, r3]
  2e4498:	6812      	ldr	r2, [r2, #0]
  2e449a:	601a      	str	r2, [r3, #0]
  2e449c:	e7e9      	b.n	2e4472 <_ZN18SideMissionManager11initMissionEv+0x26>
  2e449e:	46c0      	nop			(mov r8, r8)
  2e44a0:	0038f732 	.word	0x0038f732
  2e44a4:	00002844 	.word	0x00002844
  2e44a8:	00000644 	.word	0x00000644
  2e44ac:	00001bf4 	.word	0x00001bf4
  2e44b0:	00002ba0 	.word	0x00002ba0
  2e44b4:	000024a0 	.word	0x000024a0
