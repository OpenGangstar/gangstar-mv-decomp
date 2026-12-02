/* _ZN4Data13ActorWaitStopD0Ev
 * Data::ActorWaitStop::~ActorWaitStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52658
 * Address: 0x002f5e3d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52658
 * Status: analysis listing
 */

002f5e3c <_ZN4Data13ActorWaitStopD0Ev>:
  2f5e3c:	b510      	push	{r4, lr}
  2f5e3e:	4b08      	ldr	r3, [pc, #32]	(2f5e60 <_ZN4Data13ActorWaitStopD0Ev+0x24>)
  2f5e40:	4a08      	ldr	r2, [pc, #32]	(2f5e64 <_ZN4Data13ActorWaitStopD0Ev+0x28>)
  2f5e42:	1c04      	adds	r4, r0, #0
  2f5e44:	447b      	add	r3, pc
  2f5e46:	589a      	ldr	r2, [r3, r2]
  2f5e48:	3208      	adds	r2, #8
  2f5e4a:	6002      	str	r2, [r0, #0]
  2f5e4c:	68c0      	ldr	r0, [r0, #12]
  2f5e4e:	2800      	cmp	r0, #0
  2f5e50:	d001      	beq.n	2f5e56 <_ZN4Data13ActorWaitStopD0Ev+0x1a>
  2f5e52:	f78b fae1 	bl	281418 <_ZdaPv>
  2f5e56:	1c20      	adds	r0, r4, #0
  2f5e58:	f78b fae4 	bl	281424 <_ZdlPv>
  2f5e5c:	1c20      	adds	r0, r4, #0
  2f5e5e:	bd10      	pop	{r4, pc}
  2f5e60:	0037dd40 	.word	0x0037dd40
  2f5e64:	00003058 	.word	0x00003058
