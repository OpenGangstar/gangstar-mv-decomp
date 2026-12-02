/* _ZN4Data14ObjectToEscapeD1Ev
 * Data::ObjectToEscape::~ObjectToEscape()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54458
 * Address: 0x002f07c5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToEscape
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54458
 * Status: analysis listing
 */

002f07c4 <_ZN4Data14ObjectToEscapeD1Ev>:
  2f07c4:	b510      	push	{r4, lr}
  2f07c6:	4b07      	ldr	r3, [pc, #28]	(2f07e4 <_ZN4Data14ObjectToEscapeD1Ev+0x20>)
  2f07c8:	4a07      	ldr	r2, [pc, #28]	(2f07e8 <_ZN4Data14ObjectToEscapeD1Ev+0x24>)
  2f07ca:	1c04      	adds	r4, r0, #0
  2f07cc:	447b      	add	r3, pc
  2f07ce:	589a      	ldr	r2, [r3, r2]
  2f07d0:	3208      	adds	r2, #8
  2f07d2:	6002      	str	r2, [r0, #0]
  2f07d4:	6940      	ldr	r0, [r0, #20]
  2f07d6:	2800      	cmp	r0, #0
  2f07d8:	d001      	beq.n	2f07de <_ZN4Data14ObjectToEscapeD1Ev+0x1a>
  2f07da:	f790 fe1d 	bl	281418 <_ZdaPv>
  2f07de:	1c20      	adds	r0, r4, #0
  2f07e0:	bd10      	pop	{r4, pc}
  2f07e2:	46c0      	nop			(mov r8, r8)
  2f07e4:	003833b8 	.word	0x003833b8
  2f07e8:	00001848 	.word	0x00001848
