/* _ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev
 * ScriptCommand<Data::ActorShutdown>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66560
 * Address: 0x002ed871  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66560
 * Status: analysis listing
 */

002ed870 <_ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev>:
  2ed870:	b510      	push	{r4, lr}
  2ed872:	4b09      	ldr	r3, [pc, #36]	(2ed898 <_ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev+0x28>)
  2ed874:	4a09      	ldr	r2, [pc, #36]	(2ed89c <_ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev+0x2c>)
  2ed876:	1c04      	adds	r4, r0, #0
  2ed878:	447b      	add	r3, pc
  2ed87a:	589a      	ldr	r2, [r3, r2]
  2ed87c:	3208      	adds	r2, #8
  2ed87e:	6002      	str	r2, [r0, #0]
  2ed880:	4a07      	ldr	r2, [pc, #28]	(2ed8a0 <_ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev+0x30>)
  2ed882:	589a      	ldr	r2, [r3, r2]
  2ed884:	3208      	adds	r2, #8
  2ed886:	6082      	str	r2, [r0, #8]
  2ed888:	6940      	ldr	r0, [r0, #20]
  2ed88a:	2800      	cmp	r0, #0
  2ed88c:	d001      	beq.n	2ed892 <_ZN13ScriptCommandIN4Data13ActorShutdownEED1Ev+0x22>
  2ed88e:	f793 fdc3 	bl	281418 <_ZdaPv>
  2ed892:	1c20      	adds	r0, r4, #0
  2ed894:	bd10      	pop	{r4, pc}
  2ed896:	46c0      	nop			(mov r8, r8)
  2ed898:	0038630c 	.word	0x0038630c
  2ed89c:	000034d0 	.word	0x000034d0
  2ed8a0:	000029ac 	.word	0x000029ac
