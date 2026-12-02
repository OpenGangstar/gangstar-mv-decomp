/* _ZN14ScriptCommands21PlayerRestorePosition5setupEv
 * ScriptCommands::PlayerRestorePosition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51269
 * Address: 0x002f2c49  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51269
 * Status: analysis listing
 */

002f2c48 <_ZN14ScriptCommands21PlayerRestorePosition5setupEv>:
  2f2c48:	b510      	push	{r4, lr}
  2f2c4a:	4b04      	ldr	r3, [pc, #16]	(2f2c5c <_ZN14ScriptCommands21PlayerRestorePosition5setupEv+0x14>)
  2f2c4c:	4a04      	ldr	r2, [pc, #16]	(2f2c60 <_ZN14ScriptCommands21PlayerRestorePosition5setupEv+0x18>)
  2f2c4e:	447b      	add	r3, pc
  2f2c50:	589b      	ldr	r3, [r3, r2]
  2f2c52:	6818      	ldr	r0, [r3, #0]
  2f2c54:	f034 fdde 	bl	327814 <_ZN6Player15restorePositionEv>
  2f2c58:	bd10      	pop	{r4, pc}
  2f2c5a:	46c0      	nop			(mov r8, r8)
  2f2c5c:	00380f36 	.word	0x00380f36
  2f2c60:	00002844 	.word	0x00002844
