/* _ZN14ScriptCommands17ActorAllowCatchupD0Ev
 * ScriptCommands::ActorAllowCatchup::~ActorAllowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68115
 * Address: 0x002f8a49  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68115
 * Status: analysis listing
 */

002f8a48 <_ZN14ScriptCommands17ActorAllowCatchupD0Ev>:
  2f8a48:	b510      	push	{r4, lr}
  2f8a4a:	4b0a      	ldr	r3, [pc, #40]	(2f8a74 <_ZN14ScriptCommands17ActorAllowCatchupD0Ev+0x2c>)
  2f8a4c:	4a0a      	ldr	r2, [pc, #40]	(2f8a78 <_ZN14ScriptCommands17ActorAllowCatchupD0Ev+0x30>)
  2f8a4e:	1c04      	adds	r4, r0, #0
  2f8a50:	447b      	add	r3, pc
  2f8a52:	589a      	ldr	r2, [r3, r2]
  2f8a54:	3208      	adds	r2, #8
  2f8a56:	6002      	str	r2, [r0, #0]
  2f8a58:	4a08      	ldr	r2, [pc, #32]	(2f8a7c <_ZN14ScriptCommands17ActorAllowCatchupD0Ev+0x34>)
  2f8a5a:	589a      	ldr	r2, [r3, r2]
  2f8a5c:	3208      	adds	r2, #8
  2f8a5e:	6082      	str	r2, [r0, #8]
  2f8a60:	6940      	ldr	r0, [r0, #20]
  2f8a62:	2800      	cmp	r0, #0
  2f8a64:	d001      	beq.n	2f8a6a <_ZN14ScriptCommands17ActorAllowCatchupD0Ev+0x22>
  2f8a66:	f788 fcd7 	bl	281418 <_ZdaPv>
  2f8a6a:	1c20      	adds	r0, r4, #0
  2f8a6c:	f788 fcda 	bl	281424 <_ZdlPv>
  2f8a70:	1c20      	adds	r0, r4, #0
  2f8a72:	bd10      	pop	{r4, pc}
  2f8a74:	0037b134 	.word	0x0037b134
  2f8a78:	000024b4 	.word	0x000024b4
  2f8a7c:	00002fbc 	.word	0x00002fbc
