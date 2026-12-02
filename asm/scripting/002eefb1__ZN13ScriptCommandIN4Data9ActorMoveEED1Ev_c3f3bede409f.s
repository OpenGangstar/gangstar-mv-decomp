/* _ZN13ScriptCommandIN4Data9ActorMoveEED1Ev
 * ScriptCommand<Data::ActorMove>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69091
 * Address: 0x002eefb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69091
 * Status: analysis listing
 */

002eefb0 <_ZN13ScriptCommandIN4Data9ActorMoveEED1Ev>:
  2eefb0:	b510      	push	{r4, lr}
  2eefb2:	4b09      	ldr	r3, [pc, #36]	(2eefd8 <_ZN13ScriptCommandIN4Data9ActorMoveEED1Ev+0x28>)
  2eefb4:	4a09      	ldr	r2, [pc, #36]	(2eefdc <_ZN13ScriptCommandIN4Data9ActorMoveEED1Ev+0x2c>)
  2eefb6:	1c04      	adds	r4, r0, #0
  2eefb8:	447b      	add	r3, pc
  2eefba:	589a      	ldr	r2, [r3, r2]
  2eefbc:	3208      	adds	r2, #8
  2eefbe:	6002      	str	r2, [r0, #0]
  2eefc0:	4a07      	ldr	r2, [pc, #28]	(2eefe0 <_ZN13ScriptCommandIN4Data9ActorMoveEED1Ev+0x30>)
  2eefc2:	589a      	ldr	r2, [r3, r2]
  2eefc4:	3208      	adds	r2, #8
  2eefc6:	6082      	str	r2, [r0, #8]
  2eefc8:	69c0      	ldr	r0, [r0, #28]
  2eefca:	2800      	cmp	r0, #0
  2eefcc:	d001      	beq.n	2eefd2 <_ZN13ScriptCommandIN4Data9ActorMoveEED1Ev+0x22>
  2eefce:	f792 fa23 	bl	281418 <_ZdaPv>
  2eefd2:	1c20      	adds	r0, r4, #0
  2eefd4:	bd10      	pop	{r4, pc}
  2eefd6:	46c0      	nop			(mov r8, r8)
  2eefd8:	00384bcc 	.word	0x00384bcc
  2eefdc:	000008b4 	.word	0x000008b4
  2eefe0:	00000cec 	.word	0x00000cec
