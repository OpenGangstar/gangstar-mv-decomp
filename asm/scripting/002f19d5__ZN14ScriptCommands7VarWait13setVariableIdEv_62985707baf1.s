/* _ZN14ScriptCommands7VarWait13setVariableIdEv
 * ScriptCommands::VarWait::setVariableId()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65428
 * Address: 0x002f19d5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65428
 * Status: analysis listing
 */

002f19d4 <_ZN14ScriptCommands7VarWait13setVariableIdEv>:
  2f19d4:	b510      	push	{r4, lr}
  2f19d6:	1c04      	adds	r4, r0, #0
  2f19d8:	f017 f9d6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f19dc:	6923      	ldr	r3, [r4, #16]
  2f19de:	33ee      	adds	r3, #238
  2f19e0:	009b      	lsls	r3, r3, #2
  2f19e2:	18c0      	adds	r0, r0, r3
  2f19e4:	6963      	ldr	r3, [r4, #20]
  2f19e6:	6043      	str	r3, [r0, #4]
  2f19e8:	bd10      	pop	{r4, pc}
