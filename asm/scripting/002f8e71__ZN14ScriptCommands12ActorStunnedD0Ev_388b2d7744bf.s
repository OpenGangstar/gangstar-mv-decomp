/* _ZN14ScriptCommands12ActorStunnedD0Ev
 * ScriptCommands::ActorStunned::~ActorStunned()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49949
 * Address: 0x002f8e71  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49949
 * Status: analysis listing
 */

002f8e70 <_ZN14ScriptCommands12ActorStunnedD0Ev>:
  2f8e70:	b510      	push	{r4, lr}
  2f8e72:	4b0a      	ldr	r3, [pc, #40]	(2f8e9c <_ZN14ScriptCommands12ActorStunnedD0Ev+0x2c>)
  2f8e74:	4a0a      	ldr	r2, [pc, #40]	(2f8ea0 <_ZN14ScriptCommands12ActorStunnedD0Ev+0x30>)
  2f8e76:	1c04      	adds	r4, r0, #0
  2f8e78:	447b      	add	r3, pc
  2f8e7a:	589a      	ldr	r2, [r3, r2]
  2f8e7c:	3208      	adds	r2, #8
  2f8e7e:	6002      	str	r2, [r0, #0]
  2f8e80:	4a08      	ldr	r2, [pc, #32]	(2f8ea4 <_ZN14ScriptCommands12ActorStunnedD0Ev+0x34>)
  2f8e82:	589a      	ldr	r2, [r3, r2]
  2f8e84:	3208      	adds	r2, #8
  2f8e86:	6082      	str	r2, [r0, #8]
  2f8e88:	6940      	ldr	r0, [r0, #20]
  2f8e8a:	2800      	cmp	r0, #0
  2f8e8c:	d001      	beq.n	2f8e92 <_ZN14ScriptCommands12ActorStunnedD0Ev+0x22>
  2f8e8e:	f788 fac3 	bl	281418 <_ZdaPv>
  2f8e92:	1c20      	adds	r0, r4, #0
  2f8e94:	f788 fac6 	bl	281424 <_ZdlPv>
  2f8e98:	1c20      	adds	r0, r4, #0
  2f8e9a:	bd10      	pop	{r4, pc}
  2f8e9c:	0037ad0c 	.word	0x0037ad0c
  2f8ea0:	00001cd8 	.word	0x00001cd8
  2f8ea4:	00002a84 	.word	0x00002a84
