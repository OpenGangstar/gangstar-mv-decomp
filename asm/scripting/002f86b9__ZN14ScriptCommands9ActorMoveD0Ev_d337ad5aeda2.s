/* _ZN14ScriptCommands9ActorMoveD0Ev
 * ScriptCommands::ActorMove::~ActorMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61890
 * Address: 0x002f86b9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61890
 * Status: analysis listing
 */

002f86b8 <_ZN14ScriptCommands9ActorMoveD0Ev>:
  2f86b8:	b510      	push	{r4, lr}
  2f86ba:	4b0a      	ldr	r3, [pc, #40]	(2f86e4 <_ZN14ScriptCommands9ActorMoveD0Ev+0x2c>)
  2f86bc:	4a0a      	ldr	r2, [pc, #40]	(2f86e8 <_ZN14ScriptCommands9ActorMoveD0Ev+0x30>)
  2f86be:	1c04      	adds	r4, r0, #0
  2f86c0:	447b      	add	r3, pc
  2f86c2:	589a      	ldr	r2, [r3, r2]
  2f86c4:	3208      	adds	r2, #8
  2f86c6:	6002      	str	r2, [r0, #0]
  2f86c8:	4a08      	ldr	r2, [pc, #32]	(2f86ec <_ZN14ScriptCommands9ActorMoveD0Ev+0x34>)
  2f86ca:	589a      	ldr	r2, [r3, r2]
  2f86cc:	3208      	adds	r2, #8
  2f86ce:	6082      	str	r2, [r0, #8]
  2f86d0:	69c0      	ldr	r0, [r0, #28]
  2f86d2:	2800      	cmp	r0, #0
  2f86d4:	d001      	beq.n	2f86da <_ZN14ScriptCommands9ActorMoveD0Ev+0x22>
  2f86d6:	f788 fe9f 	bl	281418 <_ZdaPv>
  2f86da:	1c20      	adds	r0, r4, #0
  2f86dc:	f788 fea2 	bl	281424 <_ZdlPv>
  2f86e0:	1c20      	adds	r0, r4, #0
  2f86e2:	bd10      	pop	{r4, pc}
  2f86e4:	0037b4c4 	.word	0x0037b4c4
  2f86e8:	000008b4 	.word	0x000008b4
  2f86ec:	00000cec 	.word	0x00000cec
