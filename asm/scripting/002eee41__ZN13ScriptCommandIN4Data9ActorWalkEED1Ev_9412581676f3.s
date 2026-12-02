/* _ZN13ScriptCommandIN4Data9ActorWalkEED1Ev
 * ScriptCommand<Data::ActorWalk>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65647
 * Address: 0x002eee41  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65647
 * Status: analysis listing
 */

002eee40 <_ZN13ScriptCommandIN4Data9ActorWalkEED1Ev>:
  2eee40:	b510      	push	{r4, lr}
  2eee42:	4b09      	ldr	r3, [pc, #36]	(2eee68 <_ZN13ScriptCommandIN4Data9ActorWalkEED1Ev+0x28>)
  2eee44:	4a09      	ldr	r2, [pc, #36]	(2eee6c <_ZN13ScriptCommandIN4Data9ActorWalkEED1Ev+0x2c>)
  2eee46:	1c04      	adds	r4, r0, #0
  2eee48:	447b      	add	r3, pc
  2eee4a:	589a      	ldr	r2, [r3, r2]
  2eee4c:	3208      	adds	r2, #8
  2eee4e:	6002      	str	r2, [r0, #0]
  2eee50:	4a07      	ldr	r2, [pc, #28]	(2eee70 <_ZN13ScriptCommandIN4Data9ActorWalkEED1Ev+0x30>)
  2eee52:	589a      	ldr	r2, [r3, r2]
  2eee54:	3208      	adds	r2, #8
  2eee56:	6082      	str	r2, [r0, #8]
  2eee58:	6980      	ldr	r0, [r0, #24]
  2eee5a:	2800      	cmp	r0, #0
  2eee5c:	d001      	beq.n	2eee62 <_ZN13ScriptCommandIN4Data9ActorWalkEED1Ev+0x22>
  2eee5e:	f792 fadb 	bl	281418 <_ZdaPv>
  2eee62:	1c20      	adds	r0, r4, #0
  2eee64:	bd10      	pop	{r4, pc}
  2eee66:	46c0      	nop			(mov r8, r8)
  2eee68:	00384d3c 	.word	0x00384d3c
  2eee6c:	00001c60 	.word	0x00001c60
  2eee70:	00002e34 	.word	0x00002e34
