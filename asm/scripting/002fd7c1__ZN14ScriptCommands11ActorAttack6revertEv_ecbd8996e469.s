/* _ZN14ScriptCommands11ActorAttack6revertEv
 * ScriptCommands::ActorAttack::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50386
 * Address: 0x002fd7c1  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50386
 * Status: analysis listing
 */

002fd7c0 <_ZN14ScriptCommands11ActorAttack6revertEv>:
  2fd7c0:	b570      	push	{r4, r5, r6, lr}
  2fd7c2:	1c05      	adds	r5, r0, #0
  2fd7c4:	69a9      	ldr	r1, [r5, #24]
  2fd7c6:	6840      	ldr	r0, [r0, #4]
  2fd7c8:	f7ea fb56 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd7cc:	6a29      	ldr	r1, [r5, #32]
  2fd7ce:	1c04      	adds	r4, r0, #0
  2fd7d0:	6868      	ldr	r0, [r5, #4]
  2fd7d2:	f7ea fb51 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd7d6:	6823      	ldr	r3, [r4, #0]
  2fd7d8:	1c06      	adds	r6, r0, #0
  2fd7da:	2100      	movs	r1, #0
  2fd7dc:	6a5b      	ldr	r3, [r3, #36]
  2fd7de:	1c20      	adds	r0, r4, #0
  2fd7e0:	4798      	blx	r3
  2fd7e2:	2e00      	cmp	r6, #0
  2fd7e4:	d004      	beq.n	2fd7f0 <_ZN14ScriptCommands11ActorAttack6revertEv+0x30>
  2fd7e6:	1c20      	adds	r0, r4, #0
  2fd7e8:	f00e fe32 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2fd7ec:	2800      	cmp	r0, #0
  2fd7ee:	d000      	beq.n	2fd7f2 <_ZN14ScriptCommands11ActorAttack6revertEv+0x32>
  2fd7f0:	bd70      	pop	{r4, r5, r6, pc}
  2fd7f2:	1c30      	adds	r0, r6, #0
  2fd7f4:	f7a0 f824 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fd7f8:	2800      	cmp	r0, #0
  2fd7fa:	d10c      	bne.n	2fd816 <_ZN14ScriptCommands11ActorAttack6revertEv+0x56>
  2fd7fc:	4b0b      	ldr	r3, [pc, #44]	(2fd82c <_ZN14ScriptCommands11ActorAttack6revertEv+0x6c>)
  2fd7fe:	2500      	movs	r5, #0
  2fd800:	1c20      	adds	r0, r4, #0
  2fd802:	50e5      	str	r5, [r4, r3]
  2fd804:	6823      	ldr	r3, [r4, #0]
  2fd806:	216f      	movs	r1, #111
  2fd808:	2200      	movs	r2, #0
  2fd80a:	6b9b      	ldr	r3, [r3, #56]
  2fd80c:	4798      	blx	r3
  2fd80e:	23db      	movs	r3, #219
  2fd810:	00db      	lsls	r3, r3, #3
  2fd812:	50e5      	str	r5, [r4, r3]
  2fd814:	e7ec      	b.n	2fd7f0 <_ZN14ScriptCommands11ActorAttack6revertEv+0x30>
  2fd816:	f7c5 ff71 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2fd81a:	23b3      	movs	r3, #179
  2fd81c:	00db      	lsls	r3, r3, #3
  2fd81e:	58e1      	ldr	r1, [r4, r3]
  2fd820:	58f2      	ldr	r2, [r6, r3]
  2fd822:	6a6b      	ldr	r3, [r5, #36]
  2fd824:	f024 fafc 	bl	321e20 <_ZN15FactionsManager18setReputationLevelEiii>
  2fd828:	e7e8      	b.n	2fd7fc <_ZN14ScriptCommands11ActorAttack6revertEv+0x3c>
  2fd82a:	46c0      	nop			(mov r8, r8)
  2fd82c:	0000064c 	.word	0x0000064c
