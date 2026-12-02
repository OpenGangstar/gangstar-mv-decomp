/* _ZN14ScriptCommands15SystemStopMusic6updateEi
 * ScriptCommands::SystemStopMusic::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49337
 * Address: 0x002fc905  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49337
 * Status: analysis listing
 */

002fc904 <_ZN14ScriptCommands15SystemStopMusic6updateEi>:
  2fc904:	b510      	push	{r4, lr}
  2fc906:	1c04      	adds	r4, r0, #0
  2fc908:	f788 fb48 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc90c:	2201      	movs	r2, #1
  2fc90e:	6921      	ldr	r1, [r4, #16]
  2fc910:	4252      	negs	r2, r2
  2fc912:	4b02      	ldr	r3, [pc, #8]	(2fc91c <_ZN14ScriptCommands15SystemStopMusic6updateEi+0x18>)
  2fc914:	f072 fe9c 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2fc918:	2001      	movs	r0, #1
  2fc91a:	bd10      	pop	{r4, pc}
  2fc91c:	447a0000 	.word	0x447a0000
