/* _ZN14ScriptCommands12ActorStunnedD1Ev
 * ScriptCommands::ActorStunned::~ActorStunned()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48422
 * Address: 0x002edf99  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48422
 * Status: analysis listing
 */

002edf98 <_ZN14ScriptCommands12ActorStunnedD1Ev>:
  2edf98:	b510      	push	{r4, lr}
  2edf9a:	4b09      	ldr	r3, [pc, #36]	(2edfc0 <_ZN14ScriptCommands12ActorStunnedD1Ev+0x28>)
  2edf9c:	4a09      	ldr	r2, [pc, #36]	(2edfc4 <_ZN14ScriptCommands12ActorStunnedD1Ev+0x2c>)
  2edf9e:	1c04      	adds	r4, r0, #0
  2edfa0:	447b      	add	r3, pc
  2edfa2:	589a      	ldr	r2, [r3, r2]
  2edfa4:	3208      	adds	r2, #8
  2edfa6:	6002      	str	r2, [r0, #0]
  2edfa8:	4a07      	ldr	r2, [pc, #28]	(2edfc8 <_ZN14ScriptCommands12ActorStunnedD1Ev+0x30>)
  2edfaa:	589a      	ldr	r2, [r3, r2]
  2edfac:	3208      	adds	r2, #8
  2edfae:	6082      	str	r2, [r0, #8]
  2edfb0:	6940      	ldr	r0, [r0, #20]
  2edfb2:	2800      	cmp	r0, #0
  2edfb4:	d001      	beq.n	2edfba <_ZN14ScriptCommands12ActorStunnedD1Ev+0x22>
  2edfb6:	f793 fa2f 	bl	281418 <_ZdaPv>
  2edfba:	1c20      	adds	r0, r4, #0
  2edfbc:	bd10      	pop	{r4, pc}
  2edfbe:	46c0      	nop			(mov r8, r8)
  2edfc0:	00385be4 	.word	0x00385be4
  2edfc4:	00001cd8 	.word	0x00001cd8
  2edfc8:	00002a84 	.word	0x00002a84
