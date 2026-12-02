/* _ZN14ScriptCommands15SystemPlayMusic6revertEv
 * ScriptCommands::SystemPlayMusic::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48609
 * Address: 0x002fc921  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48609
 * Status: analysis listing
 */

002fc920 <_ZN14ScriptCommands15SystemPlayMusic6revertEv>:
  2fc920:	b510      	push	{r4, lr}
  2fc922:	1c04      	adds	r4, r0, #0
  2fc924:	f788 fb3a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc928:	2201      	movs	r2, #1
  2fc92a:	6961      	ldr	r1, [r4, #20]
  2fc92c:	4252      	negs	r2, r2
  2fc92e:	4b02      	ldr	r3, [pc, #8]	(2fc938 <_ZN14ScriptCommands15SystemPlayMusic6revertEv+0x18>)
  2fc930:	f072 fe8e 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2fc934:	bd10      	pop	{r4, pc}
  2fc936:	46c0      	nop			(mov r8, r8)
  2fc938:	447a0000 	.word	0x447a0000
