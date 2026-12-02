/* _ZN4Data15ActorWaitGetOutD0Ev
 * Data::ActorWaitGetOut::~ActorWaitGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49294
 * Address: 0x002f5e11  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49294
 * Status: analysis listing
 */

002f5e10 <_ZN4Data15ActorWaitGetOutD0Ev>:
  2f5e10:	b510      	push	{r4, lr}
  2f5e12:	4b08      	ldr	r3, [pc, #32]	(2f5e34 <_ZN4Data15ActorWaitGetOutD0Ev+0x24>)
  2f5e14:	4a08      	ldr	r2, [pc, #32]	(2f5e38 <_ZN4Data15ActorWaitGetOutD0Ev+0x28>)
  2f5e16:	1c04      	adds	r4, r0, #0
  2f5e18:	447b      	add	r3, pc
  2f5e1a:	589a      	ldr	r2, [r3, r2]
  2f5e1c:	3208      	adds	r2, #8
  2f5e1e:	6002      	str	r2, [r0, #0]
  2f5e20:	68c0      	ldr	r0, [r0, #12]
  2f5e22:	2800      	cmp	r0, #0
  2f5e24:	d001      	beq.n	2f5e2a <_ZN4Data15ActorWaitGetOutD0Ev+0x1a>
  2f5e26:	f78b faf7 	bl	281418 <_ZdaPv>
  2f5e2a:	1c20      	adds	r0, r4, #0
  2f5e2c:	f78b fafa 	bl	281424 <_ZdlPv>
  2f5e30:	1c20      	adds	r0, r4, #0
  2f5e32:	bd10      	pop	{r4, pc}
  2f5e34:	0037dd6c 	.word	0x0037dd6c
  2f5e38:	00001ba4 	.word	0x00001ba4
