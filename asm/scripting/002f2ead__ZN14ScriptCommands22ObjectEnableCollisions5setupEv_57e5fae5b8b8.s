/* _ZN14ScriptCommands22ObjectEnableCollisions5setupEv
 * ScriptCommands::ObjectEnableCollisions::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57600
 * Address: 0x002f2ead  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57600
 * Status: analysis listing
 */

002f2eac <_ZN14ScriptCommands22ObjectEnableCollisions5setupEv>:
  2f2eac:	b510      	push	{r4, lr}
  2f2eae:	1c03      	adds	r3, r0, #0
  2f2eb0:	6959      	ldr	r1, [r3, #20]
  2f2eb2:	6840      	ldr	r0, [r0, #4]
  2f2eb4:	f7f4 ffe0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2eb8:	1c04      	adds	r4, r0, #0
  2f2eba:	f7aa fcc1 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2ebe:	2800      	cmp	r0, #0
  2f2ec0:	d002      	beq.n	2f2ec8 <_ZN14ScriptCommands22ObjectEnableCollisions5setupEv+0x1c>
  2f2ec2:	1c20      	adds	r0, r4, #0
  2f2ec4:	f01d fdfe 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  2f2ec8:	bd10      	pop	{r4, pc}
