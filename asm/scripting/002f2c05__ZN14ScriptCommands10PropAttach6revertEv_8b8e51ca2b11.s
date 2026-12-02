/* _ZN14ScriptCommands10PropAttach6revertEv
 * ScriptCommands::PropAttach::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69053
 * Address: 0x002f2c05  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69053
 * Status: analysis listing
 */

002f2c04 <_ZN14ScriptCommands10PropAttach6revertEv>:
  2f2c04:	b510      	push	{r4, lr}
  2f2c06:	1c03      	adds	r3, r0, #0
  2f2c08:	6999      	ldr	r1, [r3, #24]
  2f2c0a:	6840      	ldr	r0, [r0, #4]
  2f2c0c:	f7f5 f934 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2c10:	f01b f8a8 	bl	30dd64 <_ZN9Character10detachPropEv>
  2f2c14:	bd10      	pop	{r4, pc}
