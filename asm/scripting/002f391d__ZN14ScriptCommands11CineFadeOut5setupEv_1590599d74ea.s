/* _ZN14ScriptCommands11CineFadeOut5setupEv
 * ScriptCommands::CineFadeOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58671
 * Address: 0x002f391d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58671
 * Status: analysis listing
 */

002f391c <_ZN14ScriptCommands11CineFadeOut5setupEv>:
  2f391c:	b510      	push	{r4, lr}
  2f391e:	4b04      	ldr	r3, [pc, #16]	(2f3930 <_ZN14ScriptCommands11CineFadeOut5setupEv+0x14>)
  2f3920:	4a04      	ldr	r2, [pc, #16]	(2f3934 <_ZN14ScriptCommands11CineFadeOut5setupEv+0x18>)
  2f3922:	447b      	add	r3, pc
  2f3924:	589b      	ldr	r3, [r3, r2]
  2f3926:	6818      	ldr	r0, [r3, #0]
  2f3928:	f7c1 fee4 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  2f392c:	bd10      	pop	{r4, pc}
  2f392e:	46c0      	nop			(mov r8, r8)
  2f3930:	00380262 	.word	0x00380262
  2f3934:	000034a4 	.word	0x000034a4
