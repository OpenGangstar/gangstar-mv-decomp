/* _ZN4Data13ObjectDisableD1Ev
 * Data::ObjectDisable::~ObjectDisable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50258
 * Address: 0x002f010d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50258
 * Status: analysis listing
 */

002f010c <_ZN4Data13ObjectDisableD1Ev>:
  2f010c:	b510      	push	{r4, lr}
  2f010e:	4b07      	ldr	r3, [pc, #28]	(2f012c <_ZN4Data13ObjectDisableD1Ev+0x20>)
  2f0110:	4a07      	ldr	r2, [pc, #28]	(2f0130 <_ZN4Data13ObjectDisableD1Ev+0x24>)
  2f0112:	1c04      	adds	r4, r0, #0
  2f0114:	447b      	add	r3, pc
  2f0116:	589a      	ldr	r2, [r3, r2]
  2f0118:	3208      	adds	r2, #8
  2f011a:	6002      	str	r2, [r0, #0]
  2f011c:	68c0      	ldr	r0, [r0, #12]
  2f011e:	2800      	cmp	r0, #0
  2f0120:	d001      	beq.n	2f0126 <_ZN4Data13ObjectDisableD1Ev+0x1a>
  2f0122:	f791 f979 	bl	281418 <_ZdaPv>
  2f0126:	1c20      	adds	r0, r4, #0
  2f0128:	bd10      	pop	{r4, pc}
  2f012a:	46c0      	nop			(mov r8, r8)
  2f012c:	00383a70 	.word	0x00383a70
  2f0130:	00002b44 	.word	0x00002b44
