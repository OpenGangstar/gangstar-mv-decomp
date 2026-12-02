/* _ZN13ScriptCommandIN4Data8ActorRunEED1Ev
 * ScriptCommand<Data::ActorRun>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60027
 * Address: 0x002eed89  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60027
 * Status: analysis listing
 */

002eed88 <_ZN13ScriptCommandIN4Data8ActorRunEED1Ev>:
  2eed88:	b510      	push	{r4, lr}
  2eed8a:	4b09      	ldr	r3, [pc, #36]	(2eedb0 <_ZN13ScriptCommandIN4Data8ActorRunEED1Ev+0x28>)
  2eed8c:	4a09      	ldr	r2, [pc, #36]	(2eedb4 <_ZN13ScriptCommandIN4Data8ActorRunEED1Ev+0x2c>)
  2eed8e:	1c04      	adds	r4, r0, #0
  2eed90:	447b      	add	r3, pc
  2eed92:	589a      	ldr	r2, [r3, r2]
  2eed94:	3208      	adds	r2, #8
  2eed96:	6002      	str	r2, [r0, #0]
  2eed98:	4a07      	ldr	r2, [pc, #28]	(2eedb8 <_ZN13ScriptCommandIN4Data8ActorRunEED1Ev+0x30>)
  2eed9a:	589a      	ldr	r2, [r3, r2]
  2eed9c:	3208      	adds	r2, #8
  2eed9e:	6082      	str	r2, [r0, #8]
  2eeda0:	6980      	ldr	r0, [r0, #24]
  2eeda2:	2800      	cmp	r0, #0
  2eeda4:	d001      	beq.n	2eedaa <_ZN13ScriptCommandIN4Data8ActorRunEED1Ev+0x22>
  2eeda6:	f792 fb37 	bl	281418 <_ZdaPv>
  2eedaa:	1c20      	adds	r0, r4, #0
  2eedac:	bd10      	pop	{r4, pc}
  2eedae:	46c0      	nop			(mov r8, r8)
  2eedb0:	00384df4 	.word	0x00384df4
  2eedb4:	00003644 	.word	0x00003644
  2eedb8:	00000ef8 	.word	0x00000ef8
