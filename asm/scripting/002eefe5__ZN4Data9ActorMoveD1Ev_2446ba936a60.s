/* _ZN4Data9ActorMoveD1Ev
 * Data::ActorMove::~ActorMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70771
 * Address: 0x002eefe5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMove
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70771
 * Status: analysis listing
 */

002eefe4 <_ZN4Data9ActorMoveD1Ev>:
  2eefe4:	b510      	push	{r4, lr}
  2eefe6:	4b07      	ldr	r3, [pc, #28]	(2ef004 <_ZN4Data9ActorMoveD1Ev+0x20>)
  2eefe8:	4a07      	ldr	r2, [pc, #28]	(2ef008 <_ZN4Data9ActorMoveD1Ev+0x24>)
  2eefea:	1c04      	adds	r4, r0, #0
  2eefec:	447b      	add	r3, pc
  2eefee:	589a      	ldr	r2, [r3, r2]
  2eeff0:	3208      	adds	r2, #8
  2eeff2:	6002      	str	r2, [r0, #0]
  2eeff4:	6940      	ldr	r0, [r0, #20]
  2eeff6:	2800      	cmp	r0, #0
  2eeff8:	d001      	beq.n	2eeffe <_ZN4Data9ActorMoveD1Ev+0x1a>
  2eeffa:	f792 fa0d 	bl	281418 <_ZdaPv>
  2eeffe:	1c20      	adds	r0, r4, #0
  2ef000:	bd10      	pop	{r4, pc}
  2ef002:	46c0      	nop			(mov r8, r8)
  2ef004:	00384b98 	.word	0x00384b98
  2ef008:	00000cec 	.word	0x00000cec
