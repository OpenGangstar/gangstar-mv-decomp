/* _ZN14ScriptCommands9ActorDownD1Ev
 * ScriptCommands::ActorDown::~ActorDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65122
 * Address: 0x002edee1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65122
 * Status: analysis listing
 */

002edee0 <_ZN14ScriptCommands9ActorDownD1Ev>:
  2edee0:	b510      	push	{r4, lr}
  2edee2:	4b09      	ldr	r3, [pc, #36]	(2edf08 <_ZN14ScriptCommands9ActorDownD1Ev+0x28>)
  2edee4:	4a09      	ldr	r2, [pc, #36]	(2edf0c <_ZN14ScriptCommands9ActorDownD1Ev+0x2c>)
  2edee6:	1c04      	adds	r4, r0, #0
  2edee8:	447b      	add	r3, pc
  2edeea:	589a      	ldr	r2, [r3, r2]
  2edeec:	3208      	adds	r2, #8
  2edeee:	6002      	str	r2, [r0, #0]
  2edef0:	4a07      	ldr	r2, [pc, #28]	(2edf10 <_ZN14ScriptCommands9ActorDownD1Ev+0x30>)
  2edef2:	589a      	ldr	r2, [r3, r2]
  2edef4:	3208      	adds	r2, #8
  2edef6:	6082      	str	r2, [r0, #8]
  2edef8:	6940      	ldr	r0, [r0, #20]
  2edefa:	2800      	cmp	r0, #0
  2edefc:	d001      	beq.n	2edf02 <_ZN14ScriptCommands9ActorDownD1Ev+0x22>
  2edefe:	f793 fa8b 	bl	281418 <_ZdaPv>
  2edf02:	1c20      	adds	r0, r4, #0
  2edf04:	bd10      	pop	{r4, pc}
  2edf06:	46c0      	nop			(mov r8, r8)
  2edf08:	00385c9c 	.word	0x00385c9c
  2edf0c:	00000650 	.word	0x00000650
  2edf10:	000016d8 	.word	0x000016d8
