/* _ZN4Data13ActorKnockOutD0Ev
 * Data::ActorKnockOut::~ActorKnockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70363
 * Address: 0x002f575d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorKnockOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70363
 * Status: analysis listing
 */

002f575c <_ZN4Data13ActorKnockOutD0Ev>:
  2f575c:	b510      	push	{r4, lr}
  2f575e:	4b08      	ldr	r3, [pc, #32]	(2f5780 <_ZN4Data13ActorKnockOutD0Ev+0x24>)
  2f5760:	4a08      	ldr	r2, [pc, #32]	(2f5784 <_ZN4Data13ActorKnockOutD0Ev+0x28>)
  2f5762:	1c04      	adds	r4, r0, #0
  2f5764:	447b      	add	r3, pc
  2f5766:	589a      	ldr	r2, [r3, r2]
  2f5768:	3208      	adds	r2, #8
  2f576a:	6002      	str	r2, [r0, #0]
  2f576c:	68c0      	ldr	r0, [r0, #12]
  2f576e:	2800      	cmp	r0, #0
  2f5770:	d001      	beq.n	2f5776 <_ZN4Data13ActorKnockOutD0Ev+0x1a>
  2f5772:	f78b fe51 	bl	281418 <_ZdaPv>
  2f5776:	1c20      	adds	r0, r4, #0
  2f5778:	f78b fe54 	bl	281424 <_ZdlPv>
  2f577c:	1c20      	adds	r0, r4, #0
  2f577e:	bd10      	pop	{r4, pc}
  2f5780:	0037e420 	.word	0x0037e420
  2f5784:	00001ce0 	.word	0x00001ce0
