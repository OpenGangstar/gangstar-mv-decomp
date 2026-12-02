/* _ZN14ScriptCommands23ObjectDisableCollisions5setupEv
 * ScriptCommands::ObjectDisableCollisions::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56400
 * Address: 0x002f2e05  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56400
 * Status: analysis listing
 */

002f2e04 <_ZN14ScriptCommands23ObjectDisableCollisions5setupEv>:
  2f2e04:	b510      	push	{r4, lr}
  2f2e06:	1c03      	adds	r3, r0, #0
  2f2e08:	6959      	ldr	r1, [r3, #20]
  2f2e0a:	6840      	ldr	r0, [r0, #4]
  2f2e0c:	f7f5 f834 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2e10:	1c04      	adds	r4, r0, #0
  2f2e12:	f7aa fd15 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2e16:	2800      	cmp	r0, #0
  2f2e18:	d002      	beq.n	2f2e20 <_ZN14ScriptCommands23ObjectDisableCollisions5setupEv+0x1c>
  2f2e1a:	1c20      	adds	r0, r4, #0
  2f2e1c:	f01d feb6 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  2f2e20:	bd10      	pop	{r4, pc}
