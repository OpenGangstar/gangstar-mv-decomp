/* _ZN4Data10ObjectStopD1Ev
 * Data::ObjectStop::~ObjectStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50816
 * Address: 0x002f059d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50816
 * Status: analysis listing
 */

002f059c <_ZN4Data10ObjectStopD1Ev>:
  2f059c:	b510      	push	{r4, lr}
  2f059e:	4b07      	ldr	r3, [pc, #28]	(2f05bc <_ZN4Data10ObjectStopD1Ev+0x20>)
  2f05a0:	4a07      	ldr	r2, [pc, #28]	(2f05c0 <_ZN4Data10ObjectStopD1Ev+0x24>)
  2f05a2:	1c04      	adds	r4, r0, #0
  2f05a4:	447b      	add	r3, pc
  2f05a6:	589a      	ldr	r2, [r3, r2]
  2f05a8:	3208      	adds	r2, #8
  2f05aa:	6002      	str	r2, [r0, #0]
  2f05ac:	68c0      	ldr	r0, [r0, #12]
  2f05ae:	2800      	cmp	r0, #0
  2f05b0:	d001      	beq.n	2f05b6 <_ZN4Data10ObjectStopD1Ev+0x1a>
  2f05b2:	f790 ff31 	bl	281418 <_ZdaPv>
  2f05b6:	1c20      	adds	r0, r4, #0
  2f05b8:	bd10      	pop	{r4, pc}
  2f05ba:	46c0      	nop			(mov r8, r8)
  2f05bc:	003835e0 	.word	0x003835e0
  2f05c0:	000012c8 	.word	0x000012c8
