/* _ZN14ScriptCommands13SystemStopSfx6updateEi
 * ScriptCommands::SystemStopSfx::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48952
 * Address: 0x002fc8cd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48952
 * Status: analysis listing
 */

002fc8cc <_ZN14ScriptCommands13SystemStopSfx6updateEi>:
  2fc8cc:	b510      	push	{r4, lr}
  2fc8ce:	1c04      	adds	r4, r0, #0
  2fc8d0:	f788 fb64 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc8d4:	2201      	movs	r2, #1
  2fc8d6:	6921      	ldr	r1, [r4, #16]
  2fc8d8:	4252      	negs	r2, r2
  2fc8da:	4b02      	ldr	r3, [pc, #8]	(2fc8e4 <_ZN14ScriptCommands13SystemStopSfx6updateEi+0x18>)
  2fc8dc:	f072 feb8 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2fc8e0:	2001      	movs	r0, #1
  2fc8e2:	bd10      	pop	{r4, pc}
  2fc8e4:	43fa0000 	.word	0x43fa0000
