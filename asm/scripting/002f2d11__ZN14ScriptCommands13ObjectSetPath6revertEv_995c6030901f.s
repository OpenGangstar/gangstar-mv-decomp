/* _ZN14ScriptCommands13ObjectSetPath6revertEv
 * ScriptCommands::ObjectSetPath::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59423
 * Address: 0x002f2d11  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59423
 * Status: analysis listing
 */

002f2d10 <_ZN14ScriptCommands13ObjectSetPath6revertEv>:
  2f2d10:	b510      	push	{r4, lr}
  2f2d12:	1c04      	adds	r4, r0, #0
  2f2d14:	6a40      	ldr	r0, [r0, #36]
  2f2d16:	2800      	cmp	r0, #0
  2f2d18:	d006      	beq.n	2f2d28 <_ZN14ScriptCommands13ObjectSetPath6revertEv+0x18>
  2f2d1a:	f019 fa53 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2f2d1e:	6a60      	ldr	r0, [r4, #36]
  2f2d20:	2100      	movs	r1, #0
  2f2d22:	6803      	ldr	r3, [r0, #0]
  2f2d24:	69db      	ldr	r3, [r3, #28]
  2f2d26:	4798      	blx	r3
  2f2d28:	bd10      	pop	{r4, pc}
