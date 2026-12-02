/* _ZN14ScriptCommands9ActorMoveD1Ev
 * ScriptCommands::ActorMove::~ActorMove()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66529
 * Address: 0x002eef69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66529
 * Status: analysis listing
 */

002eef68 <_ZN14ScriptCommands9ActorMoveD1Ev>:
  2eef68:	b510      	push	{r4, lr}
  2eef6a:	4b09      	ldr	r3, [pc, #36]	(2eef90 <_ZN14ScriptCommands9ActorMoveD1Ev+0x28>)
  2eef6c:	4a09      	ldr	r2, [pc, #36]	(2eef94 <_ZN14ScriptCommands9ActorMoveD1Ev+0x2c>)
  2eef6e:	1c04      	adds	r4, r0, #0
  2eef70:	447b      	add	r3, pc
  2eef72:	589a      	ldr	r2, [r3, r2]
  2eef74:	3208      	adds	r2, #8
  2eef76:	6002      	str	r2, [r0, #0]
  2eef78:	4a07      	ldr	r2, [pc, #28]	(2eef98 <_ZN14ScriptCommands9ActorMoveD1Ev+0x30>)
  2eef7a:	589a      	ldr	r2, [r3, r2]
  2eef7c:	3208      	adds	r2, #8
  2eef7e:	6082      	str	r2, [r0, #8]
  2eef80:	69c0      	ldr	r0, [r0, #28]
  2eef82:	2800      	cmp	r0, #0
  2eef84:	d001      	beq.n	2eef8a <_ZN14ScriptCommands9ActorMoveD1Ev+0x22>
  2eef86:	f792 fa47 	bl	281418 <_ZdaPv>
  2eef8a:	1c20      	adds	r0, r4, #0
  2eef8c:	bd10      	pop	{r4, pc}
  2eef8e:	46c0      	nop			(mov r8, r8)
  2eef90:	00384c14 	.word	0x00384c14
  2eef94:	000008b4 	.word	0x000008b4
  2eef98:	00000cec 	.word	0x00000cec
