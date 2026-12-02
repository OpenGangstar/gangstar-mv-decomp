/* _ZN4Data15ActorStayWithinD0Ev
 * Data::ActorStayWithin::~ActorStayWithin()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46082
 * Address: 0x002f5c2d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStayWithin
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46082
 * Status: analysis listing
 */

002f5c2c <_ZN4Data15ActorStayWithinD0Ev>:
  2f5c2c:	b510      	push	{r4, lr}
  2f5c2e:	4b08      	ldr	r3, [pc, #32]	(2f5c50 <_ZN4Data15ActorStayWithinD0Ev+0x24>)
  2f5c30:	4a08      	ldr	r2, [pc, #32]	(2f5c54 <_ZN4Data15ActorStayWithinD0Ev+0x28>)
  2f5c32:	1c04      	adds	r4, r0, #0
  2f5c34:	447b      	add	r3, pc
  2f5c36:	589a      	ldr	r2, [r3, r2]
  2f5c38:	3208      	adds	r2, #8
  2f5c3a:	6002      	str	r2, [r0, #0]
  2f5c3c:	6940      	ldr	r0, [r0, #20]
  2f5c3e:	2800      	cmp	r0, #0
  2f5c40:	d001      	beq.n	2f5c46 <_ZN4Data15ActorStayWithinD0Ev+0x1a>
  2f5c42:	f78b fbe9 	bl	281418 <_ZdaPv>
  2f5c46:	1c20      	adds	r0, r4, #0
  2f5c48:	f78b fbec 	bl	281424 <_ZdlPv>
  2f5c4c:	1c20      	adds	r0, r4, #0
  2f5c4e:	bd10      	pop	{r4, pc}
  2f5c50:	0037df50 	.word	0x0037df50
  2f5c54:	0000289c 	.word	0x0000289c
