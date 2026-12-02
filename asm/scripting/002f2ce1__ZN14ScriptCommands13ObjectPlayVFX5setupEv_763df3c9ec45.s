/* _ZN14ScriptCommands13ObjectPlayVFX5setupEv
 * ScriptCommands::ObjectPlayVFX::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63873
 * Address: 0x002f2ce1  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63873
 * Status: analysis listing
 */

002f2ce0 <_ZN14ScriptCommands13ObjectPlayVFX5setupEv>:
  2f2ce0:	b570      	push	{r4, r5, r6, lr}
  2f2ce2:	1c04      	adds	r4, r0, #0
  2f2ce4:	69a1      	ldr	r1, [r4, #24]
  2f2ce6:	6840      	ldr	r0, [r0, #4]
  2f2ce8:	f7f5 f8c6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2cec:	1c05      	adds	r5, r0, #0
  2f2cee:	f7aa fda7 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2cf2:	2800      	cmp	r0, #0
  2f2cf4:	d106      	bne.n	2f2d04 <_ZN14ScriptCommands13ObjectPlayVFX5setupEv+0x24>
  2f2cf6:	682a      	ldr	r2, [r5, #0]
  2f2cf8:	23cc      	movs	r3, #204
  2f2cfa:	6921      	ldr	r1, [r4, #16]
  2f2cfc:	58d3      	ldr	r3, [r2, r3]
  2f2cfe:	1c28      	adds	r0, r5, #0
  2f2d00:	4798      	blx	r3
  2f2d02:	bd70      	pop	{r4, r5, r6, pc}
  2f2d04:	6921      	ldr	r1, [r4, #16]
  2f2d06:	1c28      	adds	r0, r5, #0
  2f2d08:	f01a fc52 	bl	30d5b0 <_ZN9Character5shoutEi>
  2f2d0c:	e7f9      	b.n	2f2d02 <_ZN14ScriptCommands13ObjectPlayVFX5setupEv+0x22>
