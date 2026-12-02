/* _ZN14ScriptCommands13ObjectSetPath4skipEv
 * ScriptCommands::ObjectSetPath::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71874
 * Address: 0x002f2d2d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71874
 * Status: analysis listing
 */

002f2d2c <_ZN14ScriptCommands13ObjectSetPath4skipEv>:
  2f2d2c:	b510      	push	{r4, lr}
  2f2d2e:	1c03      	adds	r3, r0, #0
  2f2d30:	6a19      	ldr	r1, [r3, #32]
  2f2d32:	6840      	ldr	r0, [r0, #4]
  2f2d34:	f7f5 f8a0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2d38:	1e04      	subs	r4, r0, #0
  2f2d3a:	d004      	beq.n	2f2d46 <_ZN14ScriptCommands13ObjectSetPath4skipEv+0x1a>
  2f2d3c:	1c20      	adds	r0, r4, #0
  2f2d3e:	f7aa fd7f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2d42:	2800      	cmp	r0, #0
  2f2d44:	d100      	bne.n	2f2d48 <_ZN14ScriptCommands13ObjectSetPath4skipEv+0x1c>
  2f2d46:	bd10      	pop	{r4, pc}
  2f2d48:	1c20      	adds	r0, r4, #0
  2f2d4a:	f019 fb91 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f2d4e:	2800      	cmp	r0, #0
  2f2d50:	d0f9      	beq.n	2f2d46 <_ZN14ScriptCommands13ObjectSetPath4skipEv+0x1a>
  2f2d52:	1c20      	adds	r0, r4, #0
  2f2d54:	f019 fa36 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2f2d58:	6823      	ldr	r3, [r4, #0]
  2f2d5a:	1c20      	adds	r0, r4, #0
  2f2d5c:	2100      	movs	r1, #0
  2f2d5e:	69db      	ldr	r3, [r3, #28]
  2f2d60:	4798      	blx	r3
  2f2d62:	e7f0      	b.n	2f2d46 <_ZN14ScriptCommands13ObjectSetPath4skipEv+0x1a>
