/* _ZN14ScriptCommands12ObjectEnable6revertEv
 * ScriptCommands::ObjectEnable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55289
 * Address: 0x002fa1a9  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55289
 * Status: analysis listing
 */

002fa1a8 <_ZN14ScriptCommands12ObjectEnable6revertEv>:
  2fa1a8:	b570      	push	{r4, r5, r6, lr}
  2fa1aa:	1c03      	adds	r3, r0, #0
  2fa1ac:	69d9      	ldr	r1, [r3, #28]
  2fa1ae:	6840      	ldr	r0, [r0, #4]
  2fa1b0:	f7ed fe62 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa1b4:	4d18      	ldr	r5, [pc, #96]	(2fa218 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x70>)
  2fa1b6:	1c04      	adds	r4, r0, #0
  2fa1b8:	447d      	add	r5, pc
  2fa1ba:	f7a3 fadb 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2fa1be:	2800      	cmp	r0, #0
  2fa1c0:	d10e      	bne.n	2fa1e0 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x38>
  2fa1c2:	6822      	ldr	r2, [r4, #0]
  2fa1c4:	23ac      	movs	r3, #172
  2fa1c6:	1c20      	adds	r0, r4, #0
  2fa1c8:	58d3      	ldr	r3, [r2, r3]
  2fa1ca:	4798      	blx	r3
  2fa1cc:	1c20      	adds	r0, r4, #0
  2fa1ce:	f7a3 fb37 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2fa1d2:	2800      	cmp	r0, #0
  2fa1d4:	d003      	beq.n	2fa1de <_ZN14ScriptCommands12ObjectEnable6revertEv+0x36>
  2fa1d6:	2398      	movs	r3, #152
  2fa1d8:	00db      	lsls	r3, r3, #3
  2fa1da:	2200      	movs	r2, #0
  2fa1dc:	54e2      	strb	r2, [r4, r3]
  2fa1de:	bd70      	pop	{r4, r5, r6, pc}
  2fa1e0:	6822      	ldr	r2, [r4, #0]
  2fa1e2:	2388      	movs	r3, #136
  2fa1e4:	1c20      	adds	r0, r4, #0
  2fa1e6:	58d3      	ldr	r3, [r2, r3]
  2fa1e8:	4798      	blx	r3
  2fa1ea:	2800      	cmp	r0, #0
  2fa1ec:	d1e9      	bne.n	2fa1c2 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x1a>
  2fa1ee:	4b0b      	ldr	r3, [pc, #44]	(2fa21c <_ZN14ScriptCommands12ObjectEnable6revertEv+0x74>)
  2fa1f0:	58ed      	ldr	r5, [r5, r3]
  2fa1f2:	6828      	ldr	r0, [r5, #0]
  2fa1f4:	6803      	ldr	r3, [r0, #0]
  2fa1f6:	6c5b      	ldr	r3, [r3, #68]
  2fa1f8:	4798      	blx	r3
  2fa1fa:	4284      	cmp	r4, r0
  2fa1fc:	d1e1      	bne.n	2fa1c2 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x1a>
  2fa1fe:	6828      	ldr	r0, [r5, #0]
  2fa200:	3004      	adds	r0, #4
  2fa202:	f794 faa5 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa206:	2800      	cmp	r0, #0
  2fa208:	d0db      	beq.n	2fa1c2 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x1a>
  2fa20a:	88a2      	ldrh	r2, [r4, #4]
  2fa20c:	2380      	movs	r3, #128
  2fa20e:	011b      	lsls	r3, r3, #4
  2fa210:	4313      	orrs	r3, r2
  2fa212:	80a3      	strh	r3, [r4, #4]
  2fa214:	e7e3      	b.n	2fa1de <_ZN14ScriptCommands12ObjectEnable6revertEv+0x36>
  2fa216:	46c0      	nop			(mov r8, r8)
  2fa218:	003799cc 	.word	0x003799cc
  2fa21c:	00002844 	.word	0x00002844
