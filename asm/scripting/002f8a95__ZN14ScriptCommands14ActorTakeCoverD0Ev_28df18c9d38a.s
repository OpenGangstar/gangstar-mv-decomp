/* _ZN14ScriptCommands14ActorTakeCoverD0Ev
 * ScriptCommands::ActorTakeCover::~ActorTakeCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66492
 * Address: 0x002f8a95  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66492
 * Status: analysis listing
 */

002f8a94 <_ZN14ScriptCommands14ActorTakeCoverD0Ev>:
  2f8a94:	b510      	push	{r4, lr}
  2f8a96:	4b0a      	ldr	r3, [pc, #40]	(2f8ac0 <_ZN14ScriptCommands14ActorTakeCoverD0Ev+0x2c>)
  2f8a98:	4a0a      	ldr	r2, [pc, #40]	(2f8ac4 <_ZN14ScriptCommands14ActorTakeCoverD0Ev+0x30>)
  2f8a9a:	1c04      	adds	r4, r0, #0
  2f8a9c:	447b      	add	r3, pc
  2f8a9e:	589a      	ldr	r2, [r3, r2]
  2f8aa0:	3208      	adds	r2, #8
  2f8aa2:	6002      	str	r2, [r0, #0]
  2f8aa4:	4a08      	ldr	r2, [pc, #32]	(2f8ac8 <_ZN14ScriptCommands14ActorTakeCoverD0Ev+0x34>)
  2f8aa6:	589a      	ldr	r2, [r3, r2]
  2f8aa8:	3208      	adds	r2, #8
  2f8aaa:	6082      	str	r2, [r0, #8]
  2f8aac:	6940      	ldr	r0, [r0, #20]
  2f8aae:	2800      	cmp	r0, #0
  2f8ab0:	d001      	beq.n	2f8ab6 <_ZN14ScriptCommands14ActorTakeCoverD0Ev+0x22>
  2f8ab2:	f788 fcb1 	bl	281418 <_ZdaPv>
  2f8ab6:	1c20      	adds	r0, r4, #0
  2f8ab8:	f788 fcb4 	bl	281424 <_ZdlPv>
  2f8abc:	1c20      	adds	r0, r4, #0
  2f8abe:	bd10      	pop	{r4, pc}
  2f8ac0:	0037b0e8 	.word	0x0037b0e8
  2f8ac4:	0000274c 	.word	0x0000274c
  2f8ac8:	00002194 	.word	0x00002194
