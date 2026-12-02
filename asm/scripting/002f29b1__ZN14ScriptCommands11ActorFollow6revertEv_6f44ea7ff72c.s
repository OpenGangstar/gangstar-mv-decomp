/* _ZN14ScriptCommands11ActorFollow6revertEv
 * ScriptCommands::ActorFollow::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54424
 * Address: 0x002f29b1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54424
 * Status: analysis listing
 */

002f29b0 <_ZN14ScriptCommands11ActorFollow6revertEv>:
  2f29b0:	b510      	push	{r4, lr}
  2f29b2:	1c03      	adds	r3, r0, #0
  2f29b4:	6959      	ldr	r1, [r3, #20]
  2f29b6:	6840      	ldr	r0, [r0, #4]
  2f29b8:	f7f5 fa5e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f29bc:	1c04      	adds	r4, r0, #0
  2f29be:	f7aa ff3f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f29c2:	1c23      	adds	r3, r4, #0
  2f29c4:	2800      	cmp	r0, #0
  2f29c6:	d009      	beq.n	2f29dc <_ZN14ScriptCommands11ActorFollow6revertEv+0x2c>
  2f29c8:	229e      	movs	r2, #158
  2f29ca:	00d2      	lsls	r2, r2, #3
  2f29cc:	2100      	movs	r1, #0
  2f29ce:	5099      	str	r1, [r3, r2]
  2f29d0:	4a07      	ldr	r2, [pc, #28]	(2f29f0 <_ZN14ScriptCommands11ActorFollow6revertEv+0x40>)
  2f29d2:	4908      	ldr	r1, [pc, #32]	(2f29f4 <_ZN14ScriptCommands11ActorFollow6revertEv+0x44>)
  2f29d4:	5898      	ldr	r0, [r3, r2]
  2f29d6:	4001      	ands	r1, r0
  2f29d8:	5099      	str	r1, [r3, r2]
  2f29da:	bd10      	pop	{r4, pc}
  2f29dc:	1c20      	adds	r0, r4, #0
  2f29de:	f7aa fec9 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f29e2:	2300      	movs	r3, #0
  2f29e4:	2800      	cmp	r0, #0
  2f29e6:	d0ef      	beq.n	2f29c8 <_ZN14ScriptCommands11ActorFollow6revertEv+0x18>
  2f29e8:	23a0      	movs	r3, #160
  2f29ea:	009b      	lsls	r3, r3, #2
  2f29ec:	58e3      	ldr	r3, [r4, r3]
  2f29ee:	e7eb      	b.n	2f29c8 <_ZN14ScriptCommands11ActorFollow6revertEv+0x18>
  2f29f0:	00000584 	.word	0x00000584
  2f29f4:	feffffff 	.word	0xfeffffff
