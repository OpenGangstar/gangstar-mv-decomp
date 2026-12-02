/* _ZN18SideMissionManager5cleanEv
 * SideMissionManager::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58007
 * Address: 0x002e46c5  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58007
 * Status: analysis listing
 */

002e46c4 <_ZN18SideMissionManager5cleanEv>:
  2e46c4:	b570      	push	{r4, r5, r6, lr}
  2e46c6:	4c18      	ldr	r4, [pc, #96]	(2e4728 <_ZN18SideMissionManager5cleanEv+0x64>)
  2e46c8:	4e18      	ldr	r6, [pc, #96]	(2e472c <_ZN18SideMissionManager5cleanEv+0x68>)
  2e46ca:	447c      	add	r4, pc
  2e46cc:	59a3      	ldr	r3, [r4, r6]
  2e46ce:	681d      	ldr	r5, [r3, #0]
  2e46d0:	2d00      	cmp	r5, #0
  2e46d2:	d005      	beq.n	2e46e0 <_ZN18SideMissionManager5cleanEv+0x1c>
  2e46d4:	1c28      	adds	r0, r5, #0
  2e46d6:	f7fe fdb3 	bl	2e3240 <_ZN20AmbulanceSideMissionD1Ev>
  2e46da:	1c28      	adds	r0, r5, #0
  2e46dc:	f79c fea2 	bl	281424 <_ZdlPv>
  2e46e0:	59a3      	ldr	r3, [r4, r6]
  2e46e2:	4e13      	ldr	r6, [pc, #76]	(2e4730 <_ZN18SideMissionManager5cleanEv+0x6c>)
  2e46e4:	2200      	movs	r2, #0
  2e46e6:	601a      	str	r2, [r3, #0]
  2e46e8:	59a3      	ldr	r3, [r4, r6]
  2e46ea:	681d      	ldr	r5, [r3, #0]
  2e46ec:	2d00      	cmp	r5, #0
  2e46ee:	d005      	beq.n	2e46fc <_ZN18SideMissionManager5cleanEv+0x38>
  2e46f0:	1c28      	adds	r0, r5, #0
  2e46f2:	f7fe ff47 	bl	2e3584 <_ZN19DeliverySideMissionD1Ev>
  2e46f6:	1c28      	adds	r0, r5, #0
  2e46f8:	f79c fe94 	bl	281424 <_ZdlPv>
  2e46fc:	59a3      	ldr	r3, [r4, r6]
  2e46fe:	4e0d      	ldr	r6, [pc, #52]	(2e4734 <_ZN18SideMissionManager5cleanEv+0x70>)
  2e4700:	2200      	movs	r2, #0
  2e4702:	601a      	str	r2, [r3, #0]
  2e4704:	59a3      	ldr	r3, [r4, r6]
  2e4706:	681d      	ldr	r5, [r3, #0]
  2e4708:	2d00      	cmp	r5, #0
  2e470a:	d005      	beq.n	2e4718 <_ZN18SideMissionManager5cleanEv+0x54>
  2e470c:	1c28      	adds	r0, r5, #0
  2e470e:	f000 f861 	bl	2e47d4 <_ZN15TaxiSideMissionD1Ev>
  2e4712:	1c28      	adds	r0, r5, #0
  2e4714:	f79c fe86 	bl	281424 <_ZdlPv>
  2e4718:	59a2      	ldr	r2, [r4, r6]
  2e471a:	2300      	movs	r3, #0
  2e471c:	6013      	str	r3, [r2, #0]
  2e471e:	4a06      	ldr	r2, [pc, #24]	(2e4738 <_ZN18SideMissionManager5cleanEv+0x74>)
  2e4720:	58a2      	ldr	r2, [r4, r2]
  2e4722:	6013      	str	r3, [r2, #0]
  2e4724:	bd70      	pop	{r4, r5, r6, pc}
  2e4726:	46c0      	nop			(mov r8, r8)
  2e4728:	0038f4ba 	.word	0x0038f4ba
  2e472c:	00002ba0 	.word	0x00002ba0
  2e4730:	000024a0 	.word	0x000024a0
  2e4734:	00000644 	.word	0x00000644
  2e4738:	00001bf4 	.word	0x00001bf4
