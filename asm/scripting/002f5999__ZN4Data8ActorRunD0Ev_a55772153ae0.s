/* _ZN4Data8ActorRunD0Ev
 * Data::ActorRun::~ActorRun()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63860
 * Address: 0x002f5999  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRun
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63860
 * Status: analysis listing
 */

002f5998 <_ZN4Data8ActorRunD0Ev>:
  2f5998:	b510      	push	{r4, lr}
  2f599a:	4b08      	ldr	r3, [pc, #32]	(2f59bc <_ZN4Data8ActorRunD0Ev+0x24>)
  2f599c:	4a08      	ldr	r2, [pc, #32]	(2f59c0 <_ZN4Data8ActorRunD0Ev+0x28>)
  2f599e:	1c04      	adds	r4, r0, #0
  2f59a0:	447b      	add	r3, pc
  2f59a2:	589a      	ldr	r2, [r3, r2]
  2f59a4:	3208      	adds	r2, #8
  2f59a6:	6002      	str	r2, [r0, #0]
  2f59a8:	6900      	ldr	r0, [r0, #16]
  2f59aa:	2800      	cmp	r0, #0
  2f59ac:	d001      	beq.n	2f59b2 <_ZN4Data8ActorRunD0Ev+0x1a>
  2f59ae:	f78b fd33 	bl	281418 <_ZdaPv>
  2f59b2:	1c20      	adds	r0, r4, #0
  2f59b4:	f78b fd36 	bl	281424 <_ZdlPv>
  2f59b8:	1c20      	adds	r0, r4, #0
  2f59ba:	bd10      	pop	{r4, pc}
  2f59bc:	0037e1e4 	.word	0x0037e1e4
  2f59c0:	00000ef8 	.word	0x00000ef8
