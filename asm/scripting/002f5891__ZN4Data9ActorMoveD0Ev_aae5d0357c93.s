/* _ZN4Data9ActorMoveD0Ev
 * Data::ActorMove::~ActorMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53717
 * Address: 0x002f5891  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMove
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53717
 * Status: analysis listing
 */

002f5890 <_ZN4Data9ActorMoveD0Ev>:
  2f5890:	b510      	push	{r4, lr}
  2f5892:	4b08      	ldr	r3, [pc, #32]	(2f58b4 <_ZN4Data9ActorMoveD0Ev+0x24>)
  2f5894:	4a08      	ldr	r2, [pc, #32]	(2f58b8 <_ZN4Data9ActorMoveD0Ev+0x28>)
  2f5896:	1c04      	adds	r4, r0, #0
  2f5898:	447b      	add	r3, pc
  2f589a:	589a      	ldr	r2, [r3, r2]
  2f589c:	3208      	adds	r2, #8
  2f589e:	6002      	str	r2, [r0, #0]
  2f58a0:	6940      	ldr	r0, [r0, #20]
  2f58a2:	2800      	cmp	r0, #0
  2f58a4:	d001      	beq.n	2f58aa <_ZN4Data9ActorMoveD0Ev+0x1a>
  2f58a6:	f78b fdb7 	bl	281418 <_ZdaPv>
  2f58aa:	1c20      	adds	r0, r4, #0
  2f58ac:	f78b fdba 	bl	281424 <_ZdlPv>
  2f58b0:	1c20      	adds	r0, r4, #0
  2f58b2:	bd10      	pop	{r4, pc}
  2f58b4:	0037e2ec 	.word	0x0037e2ec
  2f58b8:	00000cec 	.word	0x00000cec
