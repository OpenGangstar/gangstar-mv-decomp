/* _ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev
 * ScriptCommand<Data::ActorCorrectCrash>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50825
 * Address: 0x002ece21  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50825
 * Status: analysis listing
 */

002ece20 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev>:
  2ece20:	b510      	push	{r4, lr}
  2ece22:	4b09      	ldr	r3, [pc, #36]	(2ece48 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev+0x28>)
  2ece24:	4a09      	ldr	r2, [pc, #36]	(2ece4c <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev+0x2c>)
  2ece26:	1c04      	adds	r4, r0, #0
  2ece28:	447b      	add	r3, pc
  2ece2a:	589a      	ldr	r2, [r3, r2]
  2ece2c:	3208      	adds	r2, #8
  2ece2e:	6002      	str	r2, [r0, #0]
  2ece30:	4a07      	ldr	r2, [pc, #28]	(2ece50 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev+0x30>)
  2ece32:	589a      	ldr	r2, [r3, r2]
  2ece34:	3208      	adds	r2, #8
  2ece36:	6082      	str	r2, [r0, #8]
  2ece38:	6940      	ldr	r0, [r0, #20]
  2ece3a:	2800      	cmp	r0, #0
  2ece3c:	d001      	beq.n	2ece42 <_ZN13ScriptCommandIN4Data17ActorCorrectCrashEED1Ev+0x22>
  2ece3e:	f794 faeb 	bl	281418 <_ZdaPv>
  2ece42:	1c20      	adds	r0, r4, #0
  2ece44:	bd10      	pop	{r4, pc}
  2ece46:	46c0      	nop			(mov r8, r8)
  2ece48:	00386d5c 	.word	0x00386d5c
  2ece4c:	00001814 	.word	0x00001814
  2ece50:	00001770 	.word	0x00001770
