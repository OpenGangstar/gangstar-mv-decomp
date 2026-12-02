/* _ZN4Data17ObjectSetPropertyD1Ev
 * Data::ObjectSetProperty::~ObjectSetProperty()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70584
 * Address: 0x002f04e5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetProperty
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70584
 * Status: analysis listing
 */

002f04e4 <_ZN4Data17ObjectSetPropertyD1Ev>:
  2f04e4:	b510      	push	{r4, lr}
  2f04e6:	4b07      	ldr	r3, [pc, #28]	(2f0504 <_ZN4Data17ObjectSetPropertyD1Ev+0x20>)
  2f04e8:	4a07      	ldr	r2, [pc, #28]	(2f0508 <_ZN4Data17ObjectSetPropertyD1Ev+0x24>)
  2f04ea:	1c04      	adds	r4, r0, #0
  2f04ec:	447b      	add	r3, pc
  2f04ee:	589a      	ldr	r2, [r3, r2]
  2f04f0:	3208      	adds	r2, #8
  2f04f2:	6002      	str	r2, [r0, #0]
  2f04f4:	6900      	ldr	r0, [r0, #16]
  2f04f6:	2800      	cmp	r0, #0
  2f04f8:	d001      	beq.n	2f04fe <_ZN4Data17ObjectSetPropertyD1Ev+0x1a>
  2f04fa:	f790 ff8d 	bl	281418 <_ZdaPv>
  2f04fe:	1c20      	adds	r0, r4, #0
  2f0500:	bd10      	pop	{r4, pc}
  2f0502:	46c0      	nop			(mov r8, r8)
  2f0504:	00383698 	.word	0x00383698
  2f0508:	00002e94 	.word	0x00002e94
