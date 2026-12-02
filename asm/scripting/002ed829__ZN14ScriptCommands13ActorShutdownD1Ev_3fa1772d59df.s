/* _ZN14ScriptCommands13ActorShutdownD1Ev
 * ScriptCommands::ActorShutdown::~ActorShutdown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54732
 * Address: 0x002ed829  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54732
 * Status: analysis listing
 */

002ed828 <_ZN14ScriptCommands13ActorShutdownD1Ev>:
  2ed828:	b510      	push	{r4, lr}
  2ed82a:	4b09      	ldr	r3, [pc, #36]	(2ed850 <_ZN14ScriptCommands13ActorShutdownD1Ev+0x28>)
  2ed82c:	4a09      	ldr	r2, [pc, #36]	(2ed854 <_ZN14ScriptCommands13ActorShutdownD1Ev+0x2c>)
  2ed82e:	1c04      	adds	r4, r0, #0
  2ed830:	447b      	add	r3, pc
  2ed832:	589a      	ldr	r2, [r3, r2]
  2ed834:	3208      	adds	r2, #8
  2ed836:	6002      	str	r2, [r0, #0]
  2ed838:	4a07      	ldr	r2, [pc, #28]	(2ed858 <_ZN14ScriptCommands13ActorShutdownD1Ev+0x30>)
  2ed83a:	589a      	ldr	r2, [r3, r2]
  2ed83c:	3208      	adds	r2, #8
  2ed83e:	6082      	str	r2, [r0, #8]
  2ed840:	6940      	ldr	r0, [r0, #20]
  2ed842:	2800      	cmp	r0, #0
  2ed844:	d001      	beq.n	2ed84a <_ZN14ScriptCommands13ActorShutdownD1Ev+0x22>
  2ed846:	f793 fde7 	bl	281418 <_ZdaPv>
  2ed84a:	1c20      	adds	r0, r4, #0
  2ed84c:	bd10      	pop	{r4, pc}
  2ed84e:	46c0      	nop			(mov r8, r8)
  2ed850:	00386354 	.word	0x00386354
  2ed854:	000034d0 	.word	0x000034d0
  2ed858:	000029ac 	.word	0x000029ac
