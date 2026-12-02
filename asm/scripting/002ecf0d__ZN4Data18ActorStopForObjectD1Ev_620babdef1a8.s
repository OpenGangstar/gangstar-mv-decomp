/* _ZN4Data18ActorStopForObjectD1Ev
 * Data::ActorStopForObject::~ActorStopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68665
 * Address: 0x002ecf0d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopForObject
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68665
 * Status: analysis listing
 */

002ecf0c <_ZN4Data18ActorStopForObjectD1Ev>:
  2ecf0c:	b510      	push	{r4, lr}
  2ecf0e:	4b07      	ldr	r3, [pc, #28]	(2ecf2c <_ZN4Data18ActorStopForObjectD1Ev+0x20>)
  2ecf10:	4a07      	ldr	r2, [pc, #28]	(2ecf30 <_ZN4Data18ActorStopForObjectD1Ev+0x24>)
  2ecf12:	1c04      	adds	r4, r0, #0
  2ecf14:	447b      	add	r3, pc
  2ecf16:	589a      	ldr	r2, [r3, r2]
  2ecf18:	3208      	adds	r2, #8
  2ecf1a:	6002      	str	r2, [r0, #0]
  2ecf1c:	68c0      	ldr	r0, [r0, #12]
  2ecf1e:	2800      	cmp	r0, #0
  2ecf20:	d001      	beq.n	2ecf26 <_ZN4Data18ActorStopForObjectD1Ev+0x1a>
  2ecf22:	f794 fa79 	bl	281418 <_ZdaPv>
  2ecf26:	1c20      	adds	r0, r4, #0
  2ecf28:	bd10      	pop	{r4, pc}
  2ecf2a:	46c0      	nop			(mov r8, r8)
  2ecf2c:	00386c70 	.word	0x00386c70
  2ecf30:	00002fd8 	.word	0x00002fd8
