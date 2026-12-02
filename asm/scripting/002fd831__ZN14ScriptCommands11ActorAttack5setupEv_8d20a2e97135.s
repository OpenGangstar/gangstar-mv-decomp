/* _ZN14ScriptCommands11ActorAttack5setupEv
 * ScriptCommands::ActorAttack::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57253
 * Address: 0x002fd831  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57253
 * Status: analysis listing
 */

002fd830 <_ZN14ScriptCommands11ActorAttack5setupEv>:
  2fd830:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2fd832:	1c05      	adds	r5, r0, #0
  2fd834:	69a9      	ldr	r1, [r5, #24]
  2fd836:	6840      	ldr	r0, [r0, #4]
  2fd838:	f7ea fb1e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd83c:	6a29      	ldr	r1, [r5, #32]
  2fd83e:	1c04      	adds	r4, r0, #0
  2fd840:	6868      	ldr	r0, [r5, #4]
  2fd842:	f7ea fb19 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd846:	1e06      	subs	r6, r0, #0
  2fd848:	d01c      	beq.n	2fd884 <_ZN14ScriptCommands11ActorAttack5setupEv+0x54>
  2fd84a:	6823      	ldr	r3, [r4, #0]
  2fd84c:	1c20      	adds	r0, r4, #0
  2fd84e:	1c31      	adds	r1, r6, #0
  2fd850:	6a5b      	ldr	r3, [r3, #36]
  2fd852:	4798      	blx	r3
  2fd854:	1c20      	adds	r0, r4, #0
  2fd856:	f00e fdfb 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2fd85a:	2800      	cmp	r0, #0
  2fd85c:	d008      	beq.n	2fd870 <_ZN14ScriptCommands11ActorAttack5setupEv+0x40>
  2fd85e:	4b18      	ldr	r3, [pc, #96]	(2fd8c0 <_ZN14ScriptCommands11ActorAttack5setupEv+0x90>)
  2fd860:	1c20      	adds	r0, r4, #0
  2fd862:	216f      	movs	r1, #111
  2fd864:	50e6      	str	r6, [r4, r3]
  2fd866:	6823      	ldr	r3, [r4, #0]
  2fd868:	2201      	movs	r2, #1
  2fd86a:	6b9b      	ldr	r3, [r3, #56]
  2fd86c:	4798      	blx	r3
  2fd86e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2fd870:	1c30      	adds	r0, r6, #0
  2fd872:	f79f ffe5 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fd876:	2800      	cmp	r0, #0
  2fd878:	d112      	bne.n	2fd8a0 <_ZN14ScriptCommands11ActorAttack5setupEv+0x70>
  2fd87a:	692a      	ldr	r2, [r5, #16]
  2fd87c:	23db      	movs	r3, #219
  2fd87e:	00db      	lsls	r3, r3, #3
  2fd880:	50e2      	str	r2, [r4, r3]
  2fd882:	e7ec      	b.n	2fd85e <_ZN14ScriptCommands11ActorAttack5setupEv+0x2e>
  2fd884:	6823      	ldr	r3, [r4, #0]
  2fd886:	1c20      	adds	r0, r4, #0
  2fd888:	2100      	movs	r1, #0
  2fd88a:	6a5b      	ldr	r3, [r3, #36]
  2fd88c:	4798      	blx	r3
  2fd88e:	4b0c      	ldr	r3, [pc, #48]	(2fd8c0 <_ZN14ScriptCommands11ActorAttack5setupEv+0x90>)
  2fd890:	1c20      	adds	r0, r4, #0
  2fd892:	216f      	movs	r1, #111
  2fd894:	50e6      	str	r6, [r4, r3]
  2fd896:	6823      	ldr	r3, [r4, #0]
  2fd898:	2200      	movs	r2, #0
  2fd89a:	6b9b      	ldr	r3, [r3, #56]
  2fd89c:	4798      	blx	r3
  2fd89e:	e7e6      	b.n	2fd86e <_ZN14ScriptCommands11ActorAttack5setupEv+0x3e>
  2fd8a0:	27b3      	movs	r7, #179
  2fd8a2:	00ff      	lsls	r7, r7, #3
  2fd8a4:	f7c5 ff2a 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2fd8a8:	59e1      	ldr	r1, [r4, r7]
  2fd8aa:	59f2      	ldr	r2, [r6, r7]
  2fd8ac:	f024 faa4 	bl	321df8 <_ZN15FactionsManager18getReputationLevelEii>
  2fd8b0:	6268      	str	r0, [r5, #36]
  2fd8b2:	f7c5 ff23 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2fd8b6:	59e1      	ldr	r1, [r4, r7]
  2fd8b8:	59f2      	ldr	r2, [r6, r7]
  2fd8ba:	f024 fa41 	bl	321d40 <_ZN15FactionsManager15lowerReputationEii>
  2fd8be:	e7dc      	b.n	2fd87a <_ZN14ScriptCommands11ActorAttack5setupEv+0x4a>
  2fd8c0:	0000064c 	.word	0x0000064c
