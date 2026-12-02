/* _ZN4Data15ActorStayWithinD1Ev
 * Data::ActorStayWithin::~ActorStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67280
 * Address: 0x002eda15  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStayWithin
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67280
 * Status: analysis listing
 */

002eda14 <_ZN4Data15ActorStayWithinD1Ev>:
  2eda14:	b510      	push	{r4, lr}
  2eda16:	4b07      	ldr	r3, [pc, #28]	(2eda34 <_ZN4Data15ActorStayWithinD1Ev+0x20>)
  2eda18:	4a07      	ldr	r2, [pc, #28]	(2eda38 <_ZN4Data15ActorStayWithinD1Ev+0x24>)
  2eda1a:	1c04      	adds	r4, r0, #0
  2eda1c:	447b      	add	r3, pc
  2eda1e:	589a      	ldr	r2, [r3, r2]
  2eda20:	3208      	adds	r2, #8
  2eda22:	6002      	str	r2, [r0, #0]
  2eda24:	6940      	ldr	r0, [r0, #20]
  2eda26:	2800      	cmp	r0, #0
  2eda28:	d001      	beq.n	2eda2e <_ZN4Data15ActorStayWithinD1Ev+0x1a>
  2eda2a:	f793 fcf5 	bl	281418 <_ZdaPv>
  2eda2e:	1c20      	adds	r0, r4, #0
  2eda30:	bd10      	pop	{r4, pc}
  2eda32:	46c0      	nop			(mov r8, r8)
  2eda34:	00386168 	.word	0x00386168
  2eda38:	0000289c 	.word	0x0000289c
