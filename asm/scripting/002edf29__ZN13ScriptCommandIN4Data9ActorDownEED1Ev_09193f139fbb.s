/* _ZN13ScriptCommandIN4Data9ActorDownEED1Ev
 * ScriptCommand<Data::ActorDown>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64387
 * Address: 0x002edf29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64387
 * Status: analysis listing
 */

002edf28 <_ZN13ScriptCommandIN4Data9ActorDownEED1Ev>:
  2edf28:	b510      	push	{r4, lr}
  2edf2a:	4b09      	ldr	r3, [pc, #36]	(2edf50 <_ZN13ScriptCommandIN4Data9ActorDownEED1Ev+0x28>)
  2edf2c:	4a09      	ldr	r2, [pc, #36]	(2edf54 <_ZN13ScriptCommandIN4Data9ActorDownEED1Ev+0x2c>)
  2edf2e:	1c04      	adds	r4, r0, #0
  2edf30:	447b      	add	r3, pc
  2edf32:	589a      	ldr	r2, [r3, r2]
  2edf34:	3208      	adds	r2, #8
  2edf36:	6002      	str	r2, [r0, #0]
  2edf38:	4a07      	ldr	r2, [pc, #28]	(2edf58 <_ZN13ScriptCommandIN4Data9ActorDownEED1Ev+0x30>)
  2edf3a:	589a      	ldr	r2, [r3, r2]
  2edf3c:	3208      	adds	r2, #8
  2edf3e:	6082      	str	r2, [r0, #8]
  2edf40:	6940      	ldr	r0, [r0, #20]
  2edf42:	2800      	cmp	r0, #0
  2edf44:	d001      	beq.n	2edf4a <_ZN13ScriptCommandIN4Data9ActorDownEED1Ev+0x22>
  2edf46:	f793 fa67 	bl	281418 <_ZdaPv>
  2edf4a:	1c20      	adds	r0, r4, #0
  2edf4c:	bd10      	pop	{r4, pc}
  2edf4e:	46c0      	nop			(mov r8, r8)
  2edf50:	00385c54 	.word	0x00385c54
  2edf54:	00000650 	.word	0x00000650
  2edf58:	000016d8 	.word	0x000016d8
