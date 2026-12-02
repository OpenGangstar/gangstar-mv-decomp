/* _ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc
 * ScriptCommands::StoryWaitKilled::addTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54677
 * Address: 0x002f273d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54677
 * Status: analysis listing
 */

002f273c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc>:
  2f273c:	b570      	push	{r4, r5, r6, lr}
  2f273e:	4c13      	ldr	r4, [pc, #76]	(2f278c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0x50>)
  2f2740:	2300      	movs	r3, #0
  2f2742:	56cb      	ldrsb	r3, [r1, r3]
  2f2744:	447c      	add	r4, pc
  2f2746:	2b00      	cmp	r3, #0
  2f2748:	d100      	bne.n	2f274c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0x10>
  2f274a:	bd70      	pop	{r4, r5, r6, pc}
  2f274c:	6840      	ldr	r0, [r0, #4]
  2f274e:	f7f5 fb93 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2752:	1c05      	adds	r5, r0, #0
  2f2754:	f7db fb00 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2758:	1c29      	adds	r1, r5, #0
  2f275a:	f7db ff29 	bl	2ce5b0 <_ZN12StoryManager12addHitTargetEP11LevelObject>
  2f275e:	4b0c      	ldr	r3, [pc, #48]	(2f2790 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0x54>)
  2f2760:	58e2      	ldr	r2, [r4, r3]
  2f2762:	2324      	movs	r3, #36
  2f2764:	5ceb      	ldrb	r3, [r5, r3]
  2f2766:	56d3      	ldrsb	r3, [r2, r3]
  2f2768:	2b08      	cmp	r3, #8
  2f276a:	d009      	beq.n	2f2780 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0x44>
  2f276c:	1c28      	adds	r0, r5, #0
  2f276e:	f7ab f801 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f2772:	2800      	cmp	r0, #0
  2f2774:	d0e9      	beq.n	2f274a <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0xe>
  2f2776:	1c28      	adds	r0, r5, #0
  2f2778:	2101      	movs	r1, #1
  2f277a:	f054 fc29 	bl	346fd0 <_ZN7Vehicle10tagForKillEb>
  2f277e:	e7e4      	b.n	2f274a <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0xe>
  2f2780:	1c28      	adds	r0, r5, #0
  2f2782:	2101      	movs	r1, #1
  2f2784:	f033 f828 	bl	3257d8 <_ZN3NPC10tagForKillEb>
  2f2788:	e7df      	b.n	2f274a <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKc+0xe>
  2f278a:	46c0      	nop			(mov r8, r8)
  2f278c:	00381440 	.word	0x00381440
  2f2790:	000005a4 	.word	0x000005a4
