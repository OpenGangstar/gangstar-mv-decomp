/* _ZN13ScriptCommandIN4Data10ActorGuardEED1Ev
 * ScriptCommand<Data::ActorGuard>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66268
 * Address: 0x002ef1d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66268
 * Status: analysis listing
 */

002ef1d8 <_ZN13ScriptCommandIN4Data10ActorGuardEED1Ev>:
  2ef1d8:	b510      	push	{r4, lr}
  2ef1da:	4b09      	ldr	r3, [pc, #36]	(2ef200 <_ZN13ScriptCommandIN4Data10ActorGuardEED1Ev+0x28>)
  2ef1dc:	4a09      	ldr	r2, [pc, #36]	(2ef204 <_ZN13ScriptCommandIN4Data10ActorGuardEED1Ev+0x2c>)
  2ef1de:	1c04      	adds	r4, r0, #0
  2ef1e0:	447b      	add	r3, pc
  2ef1e2:	589a      	ldr	r2, [r3, r2]
  2ef1e4:	3208      	adds	r2, #8
  2ef1e6:	6002      	str	r2, [r0, #0]
  2ef1e8:	4a07      	ldr	r2, [pc, #28]	(2ef208 <_ZN13ScriptCommandIN4Data10ActorGuardEED1Ev+0x30>)
  2ef1ea:	589a      	ldr	r2, [r3, r2]
  2ef1ec:	3208      	adds	r2, #8
  2ef1ee:	6082      	str	r2, [r0, #8]
  2ef1f0:	6940      	ldr	r0, [r0, #20]
  2ef1f2:	2800      	cmp	r0, #0
  2ef1f4:	d001      	beq.n	2ef1fa <_ZN13ScriptCommandIN4Data10ActorGuardEED1Ev+0x22>
  2ef1f6:	f792 f90f 	bl	281418 <_ZdaPv>
  2ef1fa:	1c20      	adds	r0, r4, #0
  2ef1fc:	bd10      	pop	{r4, pc}
  2ef1fe:	46c0      	nop			(mov r8, r8)
  2ef200:	003849a4 	.word	0x003849a4
  2ef204:	00001a1c 	.word	0x00001a1c
  2ef208:	00003538 	.word	0x00003538
