/* _ZN9GS3DStuff6draw2dEPK12StateMachine
 * GS3DStuff::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62651
 * Address: 0x0028f795  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62651
 * Status: analysis listing
 */

0028f794 <_ZN9GS3DStuff6draw2dEPK12StateMachine>:
  28f794:	b510      	push	{r4, lr}
  28f796:	4b05      	ldr	r3, [pc, #20]	(28f7ac <_ZN9GS3DStuff6draw2dEPK12StateMachine+0x18>)
  28f798:	4a05      	ldr	r2, [pc, #20]	(28f7b0 <_ZN9GS3DStuff6draw2dEPK12StateMachine+0x1c>)
  28f79a:	447b      	add	r3, pc
  28f79c:	589b      	ldr	r3, [r3, r2]
  28f79e:	681b      	ldr	r3, [r3, #0]
  28f7a0:	2b00      	cmp	r3, #0
  28f7a2:	d001      	beq.n	28f7a8 <_ZN9GS3DStuff6draw2dEPK12StateMachine+0x14>
  28f7a4:	f7ff ffa4 	bl	28f6f0 <_ZN9GS3DStuff15streamingDraw2dEv>
  28f7a8:	bd10      	pop	{r4, pc}
  28f7aa:	46c0      	nop			(mov r8, r8)
  28f7ac:	003e43ea 	.word	0x003e43ea
  28f7b0:	00000aa4 	.word	0x00000aa4
