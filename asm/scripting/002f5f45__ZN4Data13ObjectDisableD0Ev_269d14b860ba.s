/* _ZN4Data13ObjectDisableD0Ev
 * Data::ObjectDisable::~ObjectDisable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71526
 * Address: 0x002f5f45  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71526
 * Status: analysis listing
 */

002f5f44 <_ZN4Data13ObjectDisableD0Ev>:
  2f5f44:	b510      	push	{r4, lr}
  2f5f46:	4b08      	ldr	r3, [pc, #32]	(2f5f68 <_ZN4Data13ObjectDisableD0Ev+0x24>)
  2f5f48:	4a08      	ldr	r2, [pc, #32]	(2f5f6c <_ZN4Data13ObjectDisableD0Ev+0x28>)
  2f5f4a:	1c04      	adds	r4, r0, #0
  2f5f4c:	447b      	add	r3, pc
  2f5f4e:	589a      	ldr	r2, [r3, r2]
  2f5f50:	3208      	adds	r2, #8
  2f5f52:	6002      	str	r2, [r0, #0]
  2f5f54:	68c0      	ldr	r0, [r0, #12]
  2f5f56:	2800      	cmp	r0, #0
  2f5f58:	d001      	beq.n	2f5f5e <_ZN4Data13ObjectDisableD0Ev+0x1a>
  2f5f5a:	f78b fa5d 	bl	281418 <_ZdaPv>
  2f5f5e:	1c20      	adds	r0, r4, #0
  2f5f60:	f78b fa60 	bl	281424 <_ZdlPv>
  2f5f64:	1c20      	adds	r0, r4, #0
  2f5f66:	bd10      	pop	{r4, pc}
  2f5f68:	0037dc38 	.word	0x0037dc38
  2f5f6c:	00002b44 	.word	0x00002b44
