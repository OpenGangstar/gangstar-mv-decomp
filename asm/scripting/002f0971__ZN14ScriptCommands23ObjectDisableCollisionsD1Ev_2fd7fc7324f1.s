/* _ZN14ScriptCommands23ObjectDisableCollisionsD1Ev
 * ScriptCommands::ObjectDisableCollisions::~ObjectDisableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57001
 * Address: 0x002f0971  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57001
 * Status: analysis listing
 */

002f0970 <_ZN14ScriptCommands23ObjectDisableCollisionsD1Ev>:
  2f0970:	b510      	push	{r4, lr}
  2f0972:	4b09      	ldr	r3, [pc, #36]	(2f0998 <_ZN14ScriptCommands23ObjectDisableCollisionsD1Ev+0x28>)
  2f0974:	4a09      	ldr	r2, [pc, #36]	(2f099c <_ZN14ScriptCommands23ObjectDisableCollisionsD1Ev+0x2c>)
  2f0976:	1c04      	adds	r4, r0, #0
  2f0978:	447b      	add	r3, pc
  2f097a:	589a      	ldr	r2, [r3, r2]
  2f097c:	3208      	adds	r2, #8
  2f097e:	6002      	str	r2, [r0, #0]
  2f0980:	4a07      	ldr	r2, [pc, #28]	(2f09a0 <_ZN14ScriptCommands23ObjectDisableCollisionsD1Ev+0x30>)
  2f0982:	589a      	ldr	r2, [r3, r2]
  2f0984:	3208      	adds	r2, #8
  2f0986:	6082      	str	r2, [r0, #8]
  2f0988:	6940      	ldr	r0, [r0, #20]
  2f098a:	2800      	cmp	r0, #0
  2f098c:	d001      	beq.n	2f0992 <_ZN14ScriptCommands23ObjectDisableCollisionsD1Ev+0x22>
  2f098e:	f790 fd43 	bl	281418 <_ZdaPv>
  2f0992:	1c20      	adds	r0, r4, #0
  2f0994:	bd10      	pop	{r4, pc}
  2f0996:	46c0      	nop			(mov r8, r8)
  2f0998:	0038320c 	.word	0x0038320c
  2f099c:	00001f34 	.word	0x00001f34
  2f09a0:	00003270 	.word	0x00003270
