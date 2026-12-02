/* _ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc
 * ScriptCommands::StoryWaitBeaten::addTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53872
 * Address: 0x002f27c1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53872
 * Status: analysis listing
 */

002f27c0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc>:
  2f27c0:	b570      	push	{r4, r5, r6, lr}
  2f27c2:	4c13      	ldr	r4, [pc, #76]	(2f2810 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x50>)
  2f27c4:	2300      	movs	r3, #0
  2f27c6:	56cb      	ldrsb	r3, [r1, r3]
  2f27c8:	447c      	add	r4, pc
  2f27ca:	2b00      	cmp	r3, #0
  2f27cc:	d100      	bne.n	2f27d0 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x10>
  2f27ce:	bd70      	pop	{r4, r5, r6, pc}
  2f27d0:	6840      	ldr	r0, [r0, #4]
  2f27d2:	f7f5 fb51 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f27d6:	1c05      	adds	r5, r0, #0
  2f27d8:	f7db fabe 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f27dc:	1c29      	adds	r1, r5, #0
  2f27de:	f7db fee7 	bl	2ce5b0 <_ZN12StoryManager12addHitTargetEP11LevelObject>
  2f27e2:	4b0c      	ldr	r3, [pc, #48]	(2f2814 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x54>)
  2f27e4:	58e2      	ldr	r2, [r4, r3]
  2f27e6:	2324      	movs	r3, #36
  2f27e8:	5ceb      	ldrb	r3, [r5, r3]
  2f27ea:	56d3      	ldrsb	r3, [r2, r3]
  2f27ec:	2b08      	cmp	r3, #8
  2f27ee:	d009      	beq.n	2f2804 <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0x44>
  2f27f0:	1c28      	adds	r0, r5, #0
  2f27f2:	f7aa ffbf 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f27f6:	2800      	cmp	r0, #0
  2f27f8:	d0e9      	beq.n	2f27ce <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0xe>
  2f27fa:	1c28      	adds	r0, r5, #0
  2f27fc:	2101      	movs	r1, #1
  2f27fe:	f054 fbe7 	bl	346fd0 <_ZN7Vehicle10tagForKillEb>
  2f2802:	e7e4      	b.n	2f27ce <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0xe>
  2f2804:	1c28      	adds	r0, r5, #0
  2f2806:	2101      	movs	r1, #1
  2f2808:	f032 ffe6 	bl	3257d8 <_ZN3NPC10tagForKillEb>
  2f280c:	e7df      	b.n	2f27ce <_ZN14ScriptCommands15StoryWaitBeaten9addTargetEPKc+0xe>
  2f280e:	46c0      	nop			(mov r8, r8)
  2f2810:	003813bc 	.word	0x003813bc
  2f2814:	000005a4 	.word	0x000005a4
