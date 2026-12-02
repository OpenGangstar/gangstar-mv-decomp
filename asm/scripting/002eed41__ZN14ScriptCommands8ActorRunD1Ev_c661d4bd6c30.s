/* _ZN14ScriptCommands8ActorRunD1Ev
 * ScriptCommands::ActorRun::~ActorRun()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70593
 * Address: 0x002eed41  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70593
 * Status: analysis listing
 */

002eed40 <_ZN14ScriptCommands8ActorRunD1Ev>:
  2eed40:	b510      	push	{r4, lr}
  2eed42:	4b09      	ldr	r3, [pc, #36]	(2eed68 <_ZN14ScriptCommands8ActorRunD1Ev+0x28>)
  2eed44:	4a09      	ldr	r2, [pc, #36]	(2eed6c <_ZN14ScriptCommands8ActorRunD1Ev+0x2c>)
  2eed46:	1c04      	adds	r4, r0, #0
  2eed48:	447b      	add	r3, pc
  2eed4a:	589a      	ldr	r2, [r3, r2]
  2eed4c:	3208      	adds	r2, #8
  2eed4e:	6002      	str	r2, [r0, #0]
  2eed50:	4a07      	ldr	r2, [pc, #28]	(2eed70 <_ZN14ScriptCommands8ActorRunD1Ev+0x30>)
  2eed52:	589a      	ldr	r2, [r3, r2]
  2eed54:	3208      	adds	r2, #8
  2eed56:	6082      	str	r2, [r0, #8]
  2eed58:	6980      	ldr	r0, [r0, #24]
  2eed5a:	2800      	cmp	r0, #0
  2eed5c:	d001      	beq.n	2eed62 <_ZN14ScriptCommands8ActorRunD1Ev+0x22>
  2eed5e:	f792 fb5b 	bl	281418 <_ZdaPv>
  2eed62:	1c20      	adds	r0, r4, #0
  2eed64:	bd10      	pop	{r4, pc}
  2eed66:	46c0      	nop			(mov r8, r8)
  2eed68:	00384e3c 	.word	0x00384e3c
  2eed6c:	00003644 	.word	0x00003644
  2eed70:	00000ef8 	.word	0x00000ef8
