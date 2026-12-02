/* _ZN14ScriptCommands13SystemPlaySfx6revertEv
 * ScriptCommands::SystemPlaySfx::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67258
 * Address: 0x002fc8e9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67258
 * Status: analysis listing
 */

002fc8e8 <_ZN14ScriptCommands13SystemPlaySfx6revertEv>:
  2fc8e8:	b510      	push	{r4, lr}
  2fc8ea:	1c04      	adds	r4, r0, #0
  2fc8ec:	f788 fb56 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc8f0:	2201      	movs	r2, #1
  2fc8f2:	6921      	ldr	r1, [r4, #16]
  2fc8f4:	4252      	negs	r2, r2
  2fc8f6:	4b02      	ldr	r3, [pc, #8]	(2fc900 <_ZN14ScriptCommands13SystemPlaySfx6revertEv+0x18>)
  2fc8f8:	f072 feaa 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2fc8fc:	bd10      	pop	{r4, pc}
  2fc8fe:	46c0      	nop			(mov r8, r8)
  2fc900:	43fa0000 	.word	0x43fa0000
