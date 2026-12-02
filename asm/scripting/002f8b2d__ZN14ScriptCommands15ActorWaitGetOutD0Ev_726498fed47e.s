/* _ZN14ScriptCommands15ActorWaitGetOutD0Ev
 * ScriptCommands::ActorWaitGetOut::~ActorWaitGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47929
 * Address: 0x002f8b2d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47929
 * Status: analysis listing
 */

002f8b2c <_ZN14ScriptCommands15ActorWaitGetOutD0Ev>:
  2f8b2c:	b510      	push	{r4, lr}
  2f8b2e:	4b0a      	ldr	r3, [pc, #40]	(2f8b58 <_ZN14ScriptCommands15ActorWaitGetOutD0Ev+0x2c>)
  2f8b30:	4a0a      	ldr	r2, [pc, #40]	(2f8b5c <_ZN14ScriptCommands15ActorWaitGetOutD0Ev+0x30>)
  2f8b32:	1c04      	adds	r4, r0, #0
  2f8b34:	447b      	add	r3, pc
  2f8b36:	589a      	ldr	r2, [r3, r2]
  2f8b38:	3208      	adds	r2, #8
  2f8b3a:	6002      	str	r2, [r0, #0]
  2f8b3c:	4a08      	ldr	r2, [pc, #32]	(2f8b60 <_ZN14ScriptCommands15ActorWaitGetOutD0Ev+0x34>)
  2f8b3e:	589a      	ldr	r2, [r3, r2]
  2f8b40:	3208      	adds	r2, #8
  2f8b42:	6082      	str	r2, [r0, #8]
  2f8b44:	6940      	ldr	r0, [r0, #20]
  2f8b46:	2800      	cmp	r0, #0
  2f8b48:	d001      	beq.n	2f8b4e <_ZN14ScriptCommands15ActorWaitGetOutD0Ev+0x22>
  2f8b4a:	f788 fc65 	bl	281418 <_ZdaPv>
  2f8b4e:	1c20      	adds	r0, r4, #0
  2f8b50:	f788 fc68 	bl	281424 <_ZdlPv>
  2f8b54:	1c20      	adds	r0, r4, #0
  2f8b56:	bd10      	pop	{r4, pc}
  2f8b58:	0037b050 	.word	0x0037b050
  2f8b5c:	00000b94 	.word	0x00000b94
  2f8b60:	00001ba4 	.word	0x00001ba4
