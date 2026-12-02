/* _ZN14ScriptCommands11ActorFollow5setupEv
 * ScriptCommands::ActorFollow::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60097
 * Address: 0x002f29f9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60097
 * Status: analysis listing
 */

002f29f8 <_ZN14ScriptCommands11ActorFollow5setupEv>:
  2f29f8:	b570      	push	{r4, r5, r6, lr}
  2f29fa:	1c04      	adds	r4, r0, #0
  2f29fc:	6961      	ldr	r1, [r4, #20]
  2f29fe:	6840      	ldr	r0, [r0, #4]
  2f2a00:	f7f5 fa3a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2a04:	1c06      	adds	r6, r0, #0
  2f2a06:	f7aa ff1b 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2a0a:	1c35      	adds	r5, r6, #0
  2f2a0c:	2800      	cmp	r0, #0
  2f2a0e:	d00f      	beq.n	2f2a30 <_ZN14ScriptCommands11ActorFollow5setupEv+0x38>
  2f2a10:	6860      	ldr	r0, [r4, #4]
  2f2a12:	69e1      	ldr	r1, [r4, #28]
  2f2a14:	f7f5 fa30 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2a18:	239e      	movs	r3, #158
  2f2a1a:	00db      	lsls	r3, r3, #3
  2f2a1c:	50e8      	str	r0, [r5, r3]
  2f2a1e:	2800      	cmp	r0, #0
  2f2a20:	d010      	beq.n	2f2a44 <_ZN14ScriptCommands11ActorFollow5setupEv+0x4c>
  2f2a22:	4a0b      	ldr	r2, [pc, #44]	(2f2a50 <_ZN14ScriptCommands11ActorFollow5setupEv+0x58>)
  2f2a24:	2380      	movs	r3, #128
  2f2a26:	045b      	lsls	r3, r3, #17
  2f2a28:	58a9      	ldr	r1, [r5, r2]
  2f2a2a:	430b      	orrs	r3, r1
  2f2a2c:	50ab      	str	r3, [r5, r2]
  2f2a2e:	bd70      	pop	{r4, r5, r6, pc}
  2f2a30:	1c30      	adds	r0, r6, #0
  2f2a32:	f7aa fe9f 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f2a36:	2500      	movs	r5, #0
  2f2a38:	2800      	cmp	r0, #0
  2f2a3a:	d0e9      	beq.n	2f2a10 <_ZN14ScriptCommands11ActorFollow5setupEv+0x18>
  2f2a3c:	23a0      	movs	r3, #160
  2f2a3e:	009b      	lsls	r3, r3, #2
  2f2a40:	58f5      	ldr	r5, [r6, r3]
  2f2a42:	e7e5      	b.n	2f2a10 <_ZN14ScriptCommands11ActorFollow5setupEv+0x18>
  2f2a44:	682b      	ldr	r3, [r5, #0]
  2f2a46:	1c28      	adds	r0, r5, #0
  2f2a48:	2100      	movs	r1, #0
  2f2a4a:	69db      	ldr	r3, [r3, #28]
  2f2a4c:	4798      	blx	r3
  2f2a4e:	e7ee      	b.n	2f2a2e <_ZN14ScriptCommands11ActorFollow5setupEv+0x36>
  2f2a50:	00000584 	.word	0x00000584
