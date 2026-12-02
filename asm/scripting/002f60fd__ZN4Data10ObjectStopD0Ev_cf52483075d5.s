/* _ZN4Data10ObjectStopD0Ev
 * Data::ObjectStop::~ObjectStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59331
 * Address: 0x002f60fd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59331
 * Status: analysis listing
 */

002f60fc <_ZN4Data10ObjectStopD0Ev>:
  2f60fc:	b510      	push	{r4, lr}
  2f60fe:	4b08      	ldr	r3, [pc, #32]	(2f6120 <_ZN4Data10ObjectStopD0Ev+0x24>)
  2f6100:	4a08      	ldr	r2, [pc, #32]	(2f6124 <_ZN4Data10ObjectStopD0Ev+0x28>)
  2f6102:	1c04      	adds	r4, r0, #0
  2f6104:	447b      	add	r3, pc
  2f6106:	589a      	ldr	r2, [r3, r2]
  2f6108:	3208      	adds	r2, #8
  2f610a:	6002      	str	r2, [r0, #0]
  2f610c:	68c0      	ldr	r0, [r0, #12]
  2f610e:	2800      	cmp	r0, #0
  2f6110:	d001      	beq.n	2f6116 <_ZN4Data10ObjectStopD0Ev+0x1a>
  2f6112:	f78b f981 	bl	281418 <_ZdaPv>
  2f6116:	1c20      	adds	r0, r4, #0
  2f6118:	f78b f984 	bl	281424 <_ZdlPv>
  2f611c:	1c20      	adds	r0, r4, #0
  2f611e:	bd10      	pop	{r4, pc}
  2f6120:	0037da80 	.word	0x0037da80
  2f6124:	000012c8 	.word	0x000012c8
