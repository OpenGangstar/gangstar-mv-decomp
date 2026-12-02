/* _ZN13ScriptCommandIN4Data9ActorSailEED1Ev
 * ScriptCommand<Data::ActorSail>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47131
 * Address: 0x002ecb41  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47131
 * Status: analysis listing
 */

002ecb40 <_ZN13ScriptCommandIN4Data9ActorSailEED1Ev>:
  2ecb40:	b510      	push	{r4, lr}
  2ecb42:	4b09      	ldr	r3, [pc, #36]	(2ecb68 <_ZN13ScriptCommandIN4Data9ActorSailEED1Ev+0x28>)
  2ecb44:	4a09      	ldr	r2, [pc, #36]	(2ecb6c <_ZN13ScriptCommandIN4Data9ActorSailEED1Ev+0x2c>)
  2ecb46:	1c04      	adds	r4, r0, #0
  2ecb48:	447b      	add	r3, pc
  2ecb4a:	589a      	ldr	r2, [r3, r2]
  2ecb4c:	3208      	adds	r2, #8
  2ecb4e:	6002      	str	r2, [r0, #0]
  2ecb50:	4a07      	ldr	r2, [pc, #28]	(2ecb70 <_ZN13ScriptCommandIN4Data9ActorSailEED1Ev+0x30>)
  2ecb52:	589a      	ldr	r2, [r3, r2]
  2ecb54:	3208      	adds	r2, #8
  2ecb56:	6082      	str	r2, [r0, #8]
  2ecb58:	6940      	ldr	r0, [r0, #20]
  2ecb5a:	2800      	cmp	r0, #0
  2ecb5c:	d001      	beq.n	2ecb62 <_ZN13ScriptCommandIN4Data9ActorSailEED1Ev+0x22>
  2ecb5e:	f794 fc5b 	bl	281418 <_ZdaPv>
  2ecb62:	1c20      	adds	r0, r4, #0
  2ecb64:	bd10      	pop	{r4, pc}
  2ecb66:	46c0      	nop			(mov r8, r8)
  2ecb68:	0038703c 	.word	0x0038703c
  2ecb6c:	000019f0 	.word	0x000019f0
  2ecb70:	00001fdc 	.word	0x00001fdc
