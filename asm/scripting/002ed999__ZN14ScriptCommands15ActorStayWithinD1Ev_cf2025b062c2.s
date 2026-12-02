/* _ZN14ScriptCommands15ActorStayWithinD1Ev
 * ScriptCommands::ActorStayWithin::~ActorStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67583
 * Address: 0x002ed999  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67583
 * Status: analysis listing
 */

002ed998 <_ZN14ScriptCommands15ActorStayWithinD1Ev>:
  2ed998:	b510      	push	{r4, lr}
  2ed99a:	4b09      	ldr	r3, [pc, #36]	(2ed9c0 <_ZN14ScriptCommands15ActorStayWithinD1Ev+0x28>)
  2ed99c:	4a09      	ldr	r2, [pc, #36]	(2ed9c4 <_ZN14ScriptCommands15ActorStayWithinD1Ev+0x2c>)
  2ed99e:	1c04      	adds	r4, r0, #0
  2ed9a0:	447b      	add	r3, pc
  2ed9a2:	589a      	ldr	r2, [r3, r2]
  2ed9a4:	3208      	adds	r2, #8
  2ed9a6:	6002      	str	r2, [r0, #0]
  2ed9a8:	4a07      	ldr	r2, [pc, #28]	(2ed9c8 <_ZN14ScriptCommands15ActorStayWithinD1Ev+0x30>)
  2ed9aa:	589a      	ldr	r2, [r3, r2]
  2ed9ac:	3208      	adds	r2, #8
  2ed9ae:	6082      	str	r2, [r0, #8]
  2ed9b0:	69c0      	ldr	r0, [r0, #28]
  2ed9b2:	2800      	cmp	r0, #0
  2ed9b4:	d001      	beq.n	2ed9ba <_ZN14ScriptCommands15ActorStayWithinD1Ev+0x22>
  2ed9b6:	f793 fd2f 	bl	281418 <_ZdaPv>
  2ed9ba:	1c20      	adds	r0, r4, #0
  2ed9bc:	bd10      	pop	{r4, pc}
  2ed9be:	46c0      	nop			(mov r8, r8)
  2ed9c0:	003861e4 	.word	0x003861e4
  2ed9c4:	00000b04 	.word	0x00000b04
  2ed9c8:	0000289c 	.word	0x0000289c
