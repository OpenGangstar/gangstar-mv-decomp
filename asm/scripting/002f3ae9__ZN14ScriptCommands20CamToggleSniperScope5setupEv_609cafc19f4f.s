/* _ZN14ScriptCommands20CamToggleSniperScope5setupEv
 * ScriptCommands::CamToggleSniperScope::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53400
 * Address: 0x002f3ae9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53400
 * Status: analysis listing
 */

002f3ae8 <_ZN14ScriptCommands20CamToggleSniperScope5setupEv>:
  2f3ae8:	b510      	push	{r4, lr}
  2f3aea:	4b05      	ldr	r3, [pc, #20]	(2f3b00 <_ZN14ScriptCommands20CamToggleSniperScope5setupEv+0x18>)
  2f3aec:	4a05      	ldr	r2, [pc, #20]	(2f3b04 <_ZN14ScriptCommands20CamToggleSniperScope5setupEv+0x1c>)
  2f3aee:	7c01      	ldrb	r1, [r0, #16]
  2f3af0:	447b      	add	r3, pc
  2f3af2:	589b      	ldr	r3, [r3, r2]
  2f3af4:	681b      	ldr	r3, [r3, #0]
  2f3af6:	1c18      	adds	r0, r3, #0
  2f3af8:	f7c1 feb8 	bl	2b586c <_ZN11CHudManager18toggleSnipingScopeEb>
  2f3afc:	bd10      	pop	{r4, pc}
  2f3afe:	46c0      	nop			(mov r8, r8)
  2f3b00:	00380094 	.word	0x00380094
  2f3b04:	000034a4 	.word	0x000034a4
