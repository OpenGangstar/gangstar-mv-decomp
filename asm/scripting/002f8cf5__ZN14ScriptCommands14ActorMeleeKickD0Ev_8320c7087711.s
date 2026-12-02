/* _ZN14ScriptCommands14ActorMeleeKickD0Ev
 * ScriptCommands::ActorMeleeKick::~ActorMeleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66397
 * Address: 0x002f8cf5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66397
 * Status: analysis listing
 */

002f8cf4 <_ZN14ScriptCommands14ActorMeleeKickD0Ev>:
  2f8cf4:	b510      	push	{r4, lr}
  2f8cf6:	4b0a      	ldr	r3, [pc, #40]	(2f8d20 <_ZN14ScriptCommands14ActorMeleeKickD0Ev+0x2c>)
  2f8cf8:	4a0a      	ldr	r2, [pc, #40]	(2f8d24 <_ZN14ScriptCommands14ActorMeleeKickD0Ev+0x30>)
  2f8cfa:	1c04      	adds	r4, r0, #0
  2f8cfc:	447b      	add	r3, pc
  2f8cfe:	589a      	ldr	r2, [r3, r2]
  2f8d00:	3208      	adds	r2, #8
  2f8d02:	6002      	str	r2, [r0, #0]
  2f8d04:	4a08      	ldr	r2, [pc, #32]	(2f8d28 <_ZN14ScriptCommands14ActorMeleeKickD0Ev+0x34>)
  2f8d06:	589a      	ldr	r2, [r3, r2]
  2f8d08:	3208      	adds	r2, #8
  2f8d0a:	6082      	str	r2, [r0, #8]
  2f8d0c:	6940      	ldr	r0, [r0, #20]
  2f8d0e:	2800      	cmp	r0, #0
  2f8d10:	d001      	beq.n	2f8d16 <_ZN14ScriptCommands14ActorMeleeKickD0Ev+0x22>
  2f8d12:	f788 fb81 	bl	281418 <_ZdaPv>
  2f8d16:	1c20      	adds	r0, r4, #0
  2f8d18:	f788 fb84 	bl	281424 <_ZdlPv>
  2f8d1c:	1c20      	adds	r0, r4, #0
  2f8d1e:	bd10      	pop	{r4, pc}
  2f8d20:	0037ae88 	.word	0x0037ae88
  2f8d24:	000007d8 	.word	0x000007d8
  2f8d28:	00002f48 	.word	0x00002f48
