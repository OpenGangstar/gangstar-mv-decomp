/* _ZN14ScriptCommands13ActorMeleeHitD0Ev
 * ScriptCommands::ActorMeleeHit::~ActorMeleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47026
 * Address: 0x002f8d41  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47026
 * Status: analysis listing
 */

002f8d40 <_ZN14ScriptCommands13ActorMeleeHitD0Ev>:
  2f8d40:	b510      	push	{r4, lr}
  2f8d42:	4b0a      	ldr	r3, [pc, #40]	(2f8d6c <_ZN14ScriptCommands13ActorMeleeHitD0Ev+0x2c>)
  2f8d44:	4a0a      	ldr	r2, [pc, #40]	(2f8d70 <_ZN14ScriptCommands13ActorMeleeHitD0Ev+0x30>)
  2f8d46:	1c04      	adds	r4, r0, #0
  2f8d48:	447b      	add	r3, pc
  2f8d4a:	589a      	ldr	r2, [r3, r2]
  2f8d4c:	3208      	adds	r2, #8
  2f8d4e:	6002      	str	r2, [r0, #0]
  2f8d50:	4a08      	ldr	r2, [pc, #32]	(2f8d74 <_ZN14ScriptCommands13ActorMeleeHitD0Ev+0x34>)
  2f8d52:	589a      	ldr	r2, [r3, r2]
  2f8d54:	3208      	adds	r2, #8
  2f8d56:	6082      	str	r2, [r0, #8]
  2f8d58:	6940      	ldr	r0, [r0, #20]
  2f8d5a:	2800      	cmp	r0, #0
  2f8d5c:	d001      	beq.n	2f8d62 <_ZN14ScriptCommands13ActorMeleeHitD0Ev+0x22>
  2f8d5e:	f788 fb5b 	bl	281418 <_ZdaPv>
  2f8d62:	1c20      	adds	r0, r4, #0
  2f8d64:	f788 fb5e 	bl	281424 <_ZdlPv>
  2f8d68:	1c20      	adds	r0, r4, #0
  2f8d6a:	bd10      	pop	{r4, pc}
  2f8d6c:	0037ae3c 	.word	0x0037ae3c
  2f8d70:	00000fd8 	.word	0x00000fd8
  2f8d74:	00003464 	.word	0x00003464
