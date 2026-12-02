/* _ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev
 * ScriptCommand<Data::ActorWaitAndSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58431
 * Address: 0x002edc29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58431
 * Status: analysis listing
 */

002edc28 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev>:
  2edc28:	b510      	push	{r4, lr}
  2edc2a:	4b09      	ldr	r3, [pc, #36]	(2edc50 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev+0x28>)
  2edc2c:	4a09      	ldr	r2, [pc, #36]	(2edc54 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev+0x2c>)
  2edc2e:	1c04      	adds	r4, r0, #0
  2edc30:	447b      	add	r3, pc
  2edc32:	589a      	ldr	r2, [r3, r2]
  2edc34:	3208      	adds	r2, #8
  2edc36:	6002      	str	r2, [r0, #0]
  2edc38:	4a07      	ldr	r2, [pc, #28]	(2edc58 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev+0x30>)
  2edc3a:	589a      	ldr	r2, [r3, r2]
  2edc3c:	3208      	adds	r2, #8
  2edc3e:	6082      	str	r2, [r0, #8]
  2edc40:	6980      	ldr	r0, [r0, #24]
  2edc42:	2800      	cmp	r0, #0
  2edc44:	d001      	beq.n	2edc4a <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED1Ev+0x22>
  2edc46:	f793 fbe7 	bl	281418 <_ZdaPv>
  2edc4a:	1c20      	adds	r0, r4, #0
  2edc4c:	bd10      	pop	{r4, pc}
  2edc4e:	46c0      	nop			(mov r8, r8)
  2edc50:	00385f54 	.word	0x00385f54
  2edc54:	00000b6c 	.word	0x00000b6c
  2edc58:	00000ed0 	.word	0x00000ed0
