/* _ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc
 * ScriptCommands::StoryWaitKilled::removeTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71560
 * Address: 0x002f26b9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71560
 * Status: analysis listing
 */

002f26b8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>:
  2f26b8:	b570      	push	{r4, r5, r6, lr}
  2f26ba:	4c13      	ldr	r4, [pc, #76]	(2f2708 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0x50>)
  2f26bc:	2300      	movs	r3, #0
  2f26be:	56cb      	ldrsb	r3, [r1, r3]
  2f26c0:	447c      	add	r4, pc
  2f26c2:	2b00      	cmp	r3, #0
  2f26c4:	d100      	bne.n	2f26c8 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0x10>
  2f26c6:	bd70      	pop	{r4, r5, r6, pc}
  2f26c8:	6840      	ldr	r0, [r0, #4]
  2f26ca:	f7f5 fbd5 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f26ce:	1c05      	adds	r5, r0, #0
  2f26d0:	f7db fb42 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f26d4:	1c29      	adds	r1, r5, #0
  2f26d6:	f7db ff4f 	bl	2ce578 <_ZN12StoryManager15removeHitTargetEP11LevelObject>
  2f26da:	4b0c      	ldr	r3, [pc, #48]	(2f270c <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0x54>)
  2f26dc:	58e2      	ldr	r2, [r4, r3]
  2f26de:	2324      	movs	r3, #36
  2f26e0:	5ceb      	ldrb	r3, [r5, r3]
  2f26e2:	56d3      	ldrsb	r3, [r2, r3]
  2f26e4:	2b08      	cmp	r3, #8
  2f26e6:	d009      	beq.n	2f26fc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0x44>
  2f26e8:	1c28      	adds	r0, r5, #0
  2f26ea:	f7ab f843 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f26ee:	2800      	cmp	r0, #0
  2f26f0:	d0e9      	beq.n	2f26c6 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xe>
  2f26f2:	1c28      	adds	r0, r5, #0
  2f26f4:	2100      	movs	r1, #0
  2f26f6:	f054 fc6b 	bl	346fd0 <_ZN7Vehicle10tagForKillEb>
  2f26fa:	e7e4      	b.n	2f26c6 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xe>
  2f26fc:	1c28      	adds	r0, r5, #0
  2f26fe:	2100      	movs	r1, #0
  2f2700:	f033 f86a 	bl	3257d8 <_ZN3NPC10tagForKillEb>
  2f2704:	e7df      	b.n	2f26c6 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xe>
  2f2706:	46c0      	nop			(mov r8, r8)
  2f2708:	003814c4 	.word	0x003814c4
  2f270c:	000005a4 	.word	0x000005a4
