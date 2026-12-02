/* _ZN14ScriptCommands7TimeSet5setupEv
 * ScriptCommands::TimeSet::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53975
 * Address: 0x002f1ae1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53975
 * Status: analysis listing
 */

002f1ae0 <_ZN14ScriptCommands7TimeSet5setupEv>:
  2f1ae0:	b510      	push	{r4, lr}
  2f1ae2:	4b05      	ldr	r3, [pc, #20]	(2f1af8 <_ZN14ScriptCommands7TimeSet5setupEv+0x18>)
  2f1ae4:	4a05      	ldr	r2, [pc, #20]	(2f1afc <_ZN14ScriptCommands7TimeSet5setupEv+0x1c>)
  2f1ae6:	6901      	ldr	r1, [r0, #16]
  2f1ae8:	447b      	add	r3, pc
  2f1aea:	589b      	ldr	r3, [r3, r2]
  2f1aec:	2200      	movs	r2, #0
  2f1aee:	1c18      	adds	r0, r3, #0
  2f1af0:	f02e f802 	bl	31faf8 <_ZN7DayTime7setTimeEii>
  2f1af4:	bd10      	pop	{r4, pc}
  2f1af6:	46c0      	nop			(mov r8, r8)
  2f1af8:	0038209c 	.word	0x0038209c
  2f1afc:	000005c4 	.word	0x000005c4
